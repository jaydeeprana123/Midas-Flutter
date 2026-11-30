import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Location/Views/transit_asset_search_view.dart';
import 'package:midas/Location/location_repository.dart';
import 'package:midas/Shared/Models/app_permission_model.dart';
import 'package:midas/Shared/Services/secure_storage_service.dart';
import 'package:midas/app/routes/app_routes.dart';
import 'package:midas/Shared/Widgets/app_message_dialog.dart';
import 'package:midas/app/constants/app_strings.dart';

class TransitFormController extends GetxController {
  TransitFormController({
    required this.locationRepository,
    required this.secureStorage,
  });

  final LocationRepository locationRepository;
  final SecureStorageService secureStorage;

  final outsideOrganizationController = TextEditingController();
  final contactNameController = TextEditingController();
  final contactNumberController = TextEditingController();
  final customRemarkController = TextEditingController();

  final assets = <TransitAssetModel>[].obs;
  final fromOrganizations = <TransitOrganizationModel>[].obs;
  final toOrganizations = <TransitOrganizationModel>[].obs;
  final fromSections = <TransitSectionModel>[].obs;
  final toSections = <TransitSectionModel>[].obs;
  final contactPersons = <TransitEmployeeModel>[].obs;
  final purposes = <TransitPurposeModel>[].obs;
  final latestTransits = <LatestTransitedAssetModel>[].obs;
  final reportRows = <TransitReportRowModel>[].obs;

  final transitType = TransitType.withinOrganization.obs;
  final selectedFromOrganizationId = RxnInt();
  final selectedFromSectionId = RxnInt();
  final selectedToOrganizationId = RxnInt();
  final selectedToSectionId = RxnInt();
  final selectedContactId = RxnInt();
  final selectedOutsideType = RxnString();
  final selectedPurposeId = RxnInt();
  final isReturnable = true.obs;
  final returnDate = Rxn<DateTime>();

  final isLoading = true.obs;
  final isSubmitting = false.obs;
  final isUpdatingStatus = false.obs;
  final submitted = false.obs;
  final hasMultipleOrganizations = false.obs;
  final returnToOriginLocked = false.obs;
  final formTick = 0.obs;

  final List<TransitOrganizationModel> _allOrganizations = [];
  final List<TransitSectionModel> _allSections = [];
  final List<TransitEmployeeModel> _allEmployees = [];
  List<LatestTransitedAssetModel> _allLatest = const [];

  int _loginOrgId = 0;
  bool _lockToSection = false;
  bool _lockPurpose = false;
  bool _lockContact = false;

  bool get lockToSection => _lockToSection;
  bool get lockPurpose => _lockPurpose;
  bool get lockContact => _lockContact;
  bool get showReturnDate => isReturnable.value && !returnToOriginLocked.value;

  @override
  void onInit() {
    super.onInit();
    for (final controller in [
      outsideOrganizationController,
      contactNameController,
      contactNumberController,
      customRemarkController,
    ]) {
      controller.addListener(() => formTick.value++);
    }
    _load();
  }

  Future<void> _load() async {
    final allowed = await secureStorage.hasPermission(
      AppPermission.transitAssetsLabel,
    );
    if (isClosed) return;
    if (!allowed) {
      await showAppMessageDialog(AppStrings.transitAccessDenied);
      if (Get.currentRoute == AppRoutes.transitForm) Get.back();
      return;
    }
    isLoading.value = true;
    try {
      _loginOrgId = await secureStorage.orgId ?? 0;
      _seedAssets();
      await Future.wait([
        _loadOrganizations(),
        _loadSections(),
        _loadEmployees(),
        _loadPurposes(),
      ]);
      await _enrichAssets();
      _applySourceDefaults();
      await refreshTransitInfo();
      _applyReturnToOrigin();
    } finally {
      isLoading.value = false;
    }
  }

  void _seedAssets() {
    final args = Get.arguments;
    if (args is TransitFormArguments) {
      assets.assignAll(
        args.assets.where((asset) => asset.tagCode.trim().isNotEmpty),
      );
    }
  }

  Future<void> _loadOrganizations() async {
    try {
      final from = await locationRepository.getOrganizations();
      final all = await locationRepository.getOrganizationsUnfiltered();
      _sortOrgs(from);
      _sortOrgs(all);
      fromOrganizations.assignAll(from);
      _allOrganizations
        ..clear()
        ..addAll(all.isEmpty ? from : all);
    } on DioException catch (e) {
      if (_isNotFound(e)) return;
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToLoadTransitForm),
      );
    }
  }

  Future<void> _loadSections() async {
    try {
      final sections = await locationRepository.getSections();
      sections.sort((a, b) => _compareNames(a.name, b.name));
      _allSections
        ..clear()
        ..addAll(sections);
    } on DioException catch (e) {
      if (_isNotFound(e)) return;
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToLoadTransitForm),
      );
    }
  }

  Future<void> _loadEmployees() async {
    try {
      final employees = await locationRepository.getTransitEmployees();
      employees.sort((a, b) => _compareNames(a.name, b.name));
      _allEmployees
        ..clear()
        ..addAll(employees);
    } on DioException catch (e) {
      if (_isNotFound(e)) return;
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToLoadTransitForm),
      );
    }
  }

  Future<void> _loadPurposes() async {
    try {
      final items = await locationRepository.getTransitPurposes();
      if (!items.any((item) => item.isOther)) {
        items.add(const TransitPurposeModel(id: otherPurposeId, name: 'Other'));
      }
      purposes.assignAll(items);
    } on DioException catch (e) {
      if (_isNotFound(e)) {
        purposes.assignAll(const [
          TransitPurposeModel(id: otherPurposeId, name: 'Other'),
        ]);
        return;
      }
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToLoadTransitForm),
      );
    }
  }

  Future<void> _enrichAssets() async {
    if (_loginOrgId <= 0 || assets.isEmpty) return;
    final enriched = <TransitAssetModel>[];
    for (final asset in assets) {
      enriched.add(await _searchAsset(asset));
    }
    assets.assignAll(enriched);
  }

  Future<TransitAssetModel> _searchAsset(TransitAssetModel asset) async {
    final tag = asset.tagCode.trim();
    if (tag.isEmpty) return asset;
    try {
      final results = await locationRepository.searchAssets(
        keyword: tag,
        orgId: _loginOrgId,
      );
      TransitAssetModel? match;
      for (final item in results) {
        if (item.tagCode.toLowerCase() == tag.toLowerCase()) {
          match = item;
          break;
        }
      }
      match ??= results.length == 1 ? results.first : null;
      if (match == null) return asset;
      return match.copyWith(
        assetName: match.assetName.isEmpty ? asset.assetName : match.assetName,
        assetCode: match.assetCode.isEmpty ? asset.assetCode : match.assetCode,
        locationCode: match.locationCode.isEmpty
            ? asset.locationCode
            : match.locationCode,
      );
    } on DioException catch (e) {
      if (_isNotFound(e)) return asset;
      return asset;
    }
  }

  void _applySourceDefaults() {
    final orgIds = assets
        .map((asset) => asset.organizationId)
        .whereType<int>()
        .where((id) => id > 0)
        .toSet();
    hasMultipleOrganizations.value = orgIds.length > 1;

    final sourceOrgId = orgIds.length == 1
        ? orgIds.first
        : (_loginOrgId > 0 ? _loginOrgId : null);
    if (sourceOrgId != null) {
      _ensureOrganizationVisible(sourceOrgId);
      selectedFromOrganizationId.value = sourceOrgId;
    } else if (fromOrganizations.isNotEmpty) {
      selectedFromOrganizationId.value = fromOrganizations.first.id;
    }

    _rebuildSectionLists();
    final sectionIds = assets
        .map((asset) => asset.sectionId)
        .whereType<int>()
        .where((id) => fromSections.any((section) => section.id == id))
        .toSet();
    if (sectionIds.length == 1) {
      selectedFromSectionId.value = sectionIds.first;
      _rebuildToSections();
    }
    _rebuildToOrganizations();
    _filterContacts(selectedFromOrganizationId.value);
  }

  void _ensureOrganizationVisible(int orgId) {
    if (fromOrganizations.any((org) => org.id == orgId)) return;
    final known = _findOrg(orgId);
    TransitAssetModel? asset;
    for (final item in assets) {
      if (item.organizationId == orgId) {
        asset = item;
        break;
      }
    }
    fromOrganizations.add(
      known ??
          TransitOrganizationModel(
            id: orgId,
            name: asset?.organizationName ?? '',
          ),
    );
    _sortOrgs(fromOrganizations);
  }

  void onTransitTypeChanged(TransitType? type) {
    if (type == null || type == transitType.value) return;
    transitType.value = type;
    _resetDependentFields();
    _applyTypeRules();
  }

  void _resetDependentFields() {
    selectedToOrganizationId.value = null;
    selectedToSectionId.value = null;
    selectedContactId.value = null;
    selectedOutsideType.value = null;
    outsideOrganizationController.clear();
    contactNameController.clear();
    contactNumberController.clear();
    _clearReturnLock();
  }

  void _applyTypeRules() {
    _rebuildToOrganizations();
    _rebuildToSections();
    if (transitType.value == TransitType.withinOrganization) {
      _filterContacts(selectedFromOrganizationId.value);
      _applyReturnToOrigin();
    } else if (transitType.value == TransitType.withinOrganizationGroup) {
      contactPersons.clear();
    } else {
      contactPersons.clear();
    }
  }

  void onFromOrganizationChanged(int? orgId) {
    selectedFromOrganizationId.value = orgId;
    selectedFromSectionId.value = null;
    selectedToSectionId.value = null;
    selectedToOrganizationId.value = null;
    selectedContactId.value = null;
    contactNumberController.clear();
    _clearReturnLock();
    _rebuildSectionLists();
    _rebuildToOrganizations();
    if (transitType.value == TransitType.withinOrganization) {
      _filterContacts(orgId);
    } else if (transitType.value == TransitType.withinOrganizationGroup) {
      contactPersons.clear();
    }
  }

  void onFromSectionChanged(int? sectionId) {
    if (_lockToSection) return;
    selectedFromSectionId.value = sectionId;
    if (selectedToSectionId.value == sectionId) {
      selectedToSectionId.value = null;
    }
    _rebuildToSections();
  }

  void onToOrganizationChanged(int? orgId) {
    selectedToOrganizationId.value = orgId;
    selectedContactId.value = null;
    contactNameController.clear();
    contactNumberController.clear();
    if (transitType.value == TransitType.withinOrganizationGroup) {
      _filterContacts(orgId);
    }
  }

  void onToSectionChanged(int? sectionId) {
    if (_lockToSection) return;
    selectedToSectionId.value = sectionId;
  }

  void onContactChanged(int? employeeId) {
    if (_lockContact) return;
    selectedContactId.value = employeeId;
    final employee = _employeeById(employeeId);
    if (employee == null) {
      if (transitType.value != TransitType.outsideOrganization) {
        contactNumberController.clear();
      }
      return;
    }
    contactNumberController.text = employee.mobileNo;
  }

  void onOutsideTypeChanged(String? value) {
    selectedOutsideType.value = value;
  }

  void onPurposeChanged(int? purposeId) {
    if (_lockPurpose) return;
    selectedPurposeId.value = purposeId;
    if (purposeId != otherPurposeId) {
      customRemarkController.clear();
    }
  }

  void onReturnableChanged(bool value) {
    if (returnToOriginLocked.value) return;
    isReturnable.value = value;
    if (!value) returnDate.value = null;
  }

  Future<void> changeAsset() async {
    if (isSubmitting.value || isLoading.value) return;
    final asset = await openTransitAssetSearch(
      locationRepository: locationRepository,
      secureStorage: secureStorage,
    );
    if (asset == null || asset.tagCode.trim().isEmpty || isClosed) return;

    assets.assignAll([asset]);
    _resetFormForNewAsset();
    _applySourceDefaults();
    await refreshTransitInfo();
    if (isClosed) return;
    _applyReturnToOrigin();
  }

  void _resetFormForNewAsset() {
    submitted.value = false;
    transitType.value = TransitType.withinOrganization;
    selectedFromOrganizationId.value = null;
    selectedFromSectionId.value = null;
    selectedPurposeId.value = null;
    customRemarkController.clear();
    isReturnable.value = true;
    returnDate.value = null;
    outsideOrganizationController.clear();
    latestTransits.clear();
    reportRows.clear();
    hasMultipleOrganizations.value = false;
    _resetDependentFields();
  }

  Future<void> pickReturnDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = returnDate.value ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(today) ? today : initial,
      firstDate: today,
      lastDate: DateTime(today.year + 5, today.month, today.day),
    );
    if (picked != null) {
      returnDate.value = DateTime(picked.year, picked.month, picked.day);
    }
  }

  Future<void> createTransit() async {
    if (isSubmitting.value) return;
    submitted.value = true;
    formTick.value++;
    final error = validate();
    if (error != null) {
      await showAppMessageDialog(error);
      return;
    }

    isSubmitting.value = true;
    try {
      final response = await locationRepository.createTransit(_buildRequest());
      final message = response.message.trim().isNotEmpty
          ? response.message.trim()
          : response.isSuccess
          ? AppStrings.transitCreatedSuccessfully
          : AppStrings.unableToCreateTransit;
      await showAppMessageDialog(message);
      if (response.isSuccess && !isClosed) {
        Get.back();
      }
    } on DioException catch (e) {
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToCreateTransitRetry),
      );
    } catch (_) {
      await showAppMessageDialog(AppStrings.unableToCreateTransitRetry);
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> updateStatus(
    LatestTransitedAssetModel asset,
    String status,
  ) async {
    final id = asset.transitDetailId;
    if (id == null || id <= 0 || isUpdatingStatus.value) return;
    isUpdatingStatus.value = true;
    try {
      final response = await locationRepository.updateTransitStatus(
        transitDetailId: id,
        status: status,
      );
      await refreshTransitInfo();
      await showAppMessageDialog(
        response.message.trim().isNotEmpty
            ? response.message.trim()
            : response.isSuccess
            ? AppStrings.transitStatusUpdated
            : AppStrings.unableToUpdateTransitStatus,
      );
    } on DioException catch (e) {
      await showAppMessageDialog(
        _dioMessage(e, AppStrings.unableToUpdateTransitStatus),
      );
    } catch (_) {
      await showAppMessageDialog(AppStrings.unableToUpdateTransitStatus);
    } finally {
      isUpdatingStatus.value = false;
    }
  }

  Future<void> refreshTransitInfo() async {
    await Future.wait([_loadLatest(), _loadReport()]);
  }

  Future<void> _loadLatest() async {
    try {
      _allLatest = await locationRepository.getLatestTransitedAssets();
      final tags = assets
          .map((asset) => asset.tagCode.trim().toLowerCase())
          .where((tag) => tag.isNotEmpty)
          .toSet();
      latestTransits.assignAll(
        tags.isEmpty
            ? _allLatest
            : _allLatest.where(
                (item) => tags.contains(item.tagCode.trim().toLowerCase()),
              ),
      );
    } on DioException catch (e) {
      if (_isNotFound(e)) {
        _allLatest = const [];
        latestTransits.clear();
        return;
      }
    }
  }

  Future<void> _loadReport() async {
    final orgId = selectedFromOrganizationId.value ?? _loginOrgId;
    if (orgId <= 0) return;
    try {
      final rows = await locationRepository.getTransitStockInReport(
        orgId: orgId,
      );
      final tags = assets
          .map((asset) => asset.tagCode.trim().toLowerCase())
          .where((tag) => tag.isNotEmpty)
          .toSet();
      final matched = rows
          .where((row) => tags.contains(row.tagCode.trim().toLowerCase()))
          .toList();
      reportRows.assignAll(matched.isNotEmpty ? matched : rows.take(20));
    } on DioException catch (e) {
      if (_isNotFound(e)) {
        reportRows.clear();
      }
    }
  }

  CreateTransitRequest _buildRequest() {
    final type = transitType.value;
    final purpose = _purposeById(selectedPurposeId.value);
    final employee = _employeeById(selectedContactId.value);
    final phone = contactNumberController.text.trim();
    final returnable = isReturnable.value && !returnToOriginLocked.value;
    return CreateTransitRequest(
      tagCodes: assets
          .map((asset) => asset.tagCode.trim())
          .where((tag) => tag.isNotEmpty)
          .toSet()
          .toList(),
      fromOrganizationId: selectedFromOrganizationId.value,
      fromSectionId: selectedFromSectionId.value,
      toOrganizationId: type == TransitType.withinOrganizationGroup
          ? selectedToOrganizationId.value
          : null,
      toSectionId: type == TransitType.withinOrganization
          ? selectedToSectionId.value
          : null,
      outsideOrganizationName: type == TransitType.outsideOrganization
          ? _nullIfEmpty(outsideOrganizationController.text)
          : null,
      outsideType: type == TransitType.outsideOrganization
          ? selectedOutsideType.value
          : null,
      contactPersonId: type == TransitType.outsideOrganization
          ? null
          : selectedContactId.value,
      contactName: type == TransitType.outsideOrganization
          ? _nullIfEmpty(contactNameController.text)
          : _nullIfEmpty(employee?.name ?? ''),
      contactNumber: _nullIfEmpty(phone),
      remarksId: purpose == null || purpose.isOther ? null : purpose.id,
      customRemark: purpose != null && purpose.isOther
          ? _nullIfEmpty(customRemarkController.text)
          : null,
      isReturnable: isReturnable.value,
      returnDate: returnable && returnDate.value != null
          ? _formatApiDate(returnDate.value!)
          : null,
    );
  }

  void _resetEntryFields() {
    submitted.value = false;
    _resetDependentFields();
    selectedPurposeId.value = null;
    customRemarkController.clear();
    isReturnable.value = true;
    returnDate.value = null;
    _applyTypeRules();
  }

  String? validate() {
    formTick.value;
    if (assets.isEmpty) return AppStrings.assetsRequiredForTransit;
    if (hasMultipleOrganizations.value) {
      return AppStrings.multipleOrganizationsWarning;
    }
    if (selectedFromOrganizationId.value == null) {
      return AppStrings.fromOrganizationRequired;
    }
    if (selectedFromSectionId.value == null) {
      return AppStrings.fromSectionRequired;
    }

    switch (transitType.value) {
      case TransitType.withinOrganization:
        if (selectedToSectionId.value == null) {
          return AppStrings.toSectionRequired;
        }
        if (selectedContactId.value == null)
          return AppStrings.contactPersonRequired;
      case TransitType.withinOrganizationGroup:
        if (selectedToOrganizationId.value == null) {
          return AppStrings.toOrganizationRequired;
        }
        if (selectedContactId.value == null)
          return AppStrings.contactPersonRequired;
      case TransitType.outsideOrganization:
        if (outsideOrganizationController.text.trim().isEmpty) {
          return AppStrings.outsideOrganizationNameRequired;
        }
        if (selectedOutsideType.value == null ||
            selectedOutsideType.value!.isEmpty) {
          return AppStrings.outsideTypeRequired;
        }
        if (contactNameController.text.trim().isEmpty) {
          return AppStrings.contactNameRequired;
        }
    }

    final phone = contactNumberController.text.trim();
    if (phone.isNotEmpty && !_isValidContactNumber(phone)) {
      return AppStrings.invalidContactNumber;
    }
    if (selectedPurposeId.value == null) return AppStrings.purposeRequired;
    if (selectedPurposeId.value == otherPurposeId &&
        customRemarkController.text.trim().isEmpty) {
      return AppStrings.customRemarkRequired;
    }
    if (showReturnDate) {
      final date = returnDate.value;
      if (date == null) return AppStrings.expectedReturnDateRequired;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final selected = DateTime(date.year, date.month, date.day);
      if (selected.isBefore(today)) return AppStrings.returnDateCannotBePast;
    }
    return null;
  }

  String? get fromOrganizationError =>
      submitted.value && selectedFromOrganizationId.value == null
      ? AppStrings.fromOrganizationRequired
      : null;

  String? get fromSectionError =>
      submitted.value && selectedFromSectionId.value == null
      ? AppStrings.fromSectionRequired
      : null;

  String? get toSectionError =>
      submitted.value &&
          transitType.value == TransitType.withinOrganization &&
          selectedToSectionId.value == null
      ? AppStrings.toSectionRequired
      : null;

  String? get toOrganizationError =>
      submitted.value &&
          transitType.value == TransitType.withinOrganizationGroup &&
          selectedToOrganizationId.value == null
      ? AppStrings.toOrganizationRequired
      : null;

  String? get contactPersonError =>
      submitted.value &&
          transitType.value != TransitType.outsideOrganization &&
          selectedContactId.value == null
      ? AppStrings.contactPersonRequired
      : null;

  String? get outsideNameError {
    formTick.value;
    if (!submitted.value ||
        transitType.value != TransitType.outsideOrganization) {
      return null;
    }
    return outsideOrganizationController.text.trim().isEmpty
        ? AppStrings.outsideOrganizationNameRequired
        : null;
  }

  String? get outsideTypeError =>
      submitted.value &&
          transitType.value == TransitType.outsideOrganization &&
          (selectedOutsideType.value == null ||
              selectedOutsideType.value!.isEmpty)
      ? AppStrings.outsideTypeRequired
      : null;

  String? get contactNameError {
    formTick.value;
    if (!submitted.value ||
        transitType.value != TransitType.outsideOrganization) {
      return null;
    }
    return contactNameController.text.trim().isEmpty
        ? AppStrings.contactNameRequired
        : null;
  }

  String? get contactNumberError {
    formTick.value;
    final phone = contactNumberController.text.trim();
    if (!submitted.value || phone.isEmpty) return null;
    return _isValidContactNumber(phone)
        ? null
        : AppStrings.invalidContactNumber;
  }

  String? get purposeError => submitted.value && selectedPurposeId.value == null
      ? AppStrings.purposeRequired
      : null;

  String? get customRemarkError {
    formTick.value;
    if (!submitted.value || selectedPurposeId.value != otherPurposeId) {
      return null;
    }
    return customRemarkController.text.trim().isEmpty
        ? AppStrings.customRemarkRequired
        : null;
  }

  String? get returnDateError {
    if (!submitted.value || !showReturnDate) return null;
    if (returnDate.value == null) return AppStrings.expectedReturnDateRequired;
    return null;
  }

  String get returnDateText {
    final date = returnDate.value;
    if (date == null) return '';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day-$month-${date.year}';
  }

  bool get contactNumberEditable =>
      transitType.value == TransitType.outsideOrganization;

  bool get contactPersonEnabled {
    if (_lockContact) return false;
    if (transitType.value == TransitType.withinOrganizationGroup) {
      return selectedToOrganizationId.value != null;
    }
    if (transitType.value == TransitType.withinOrganization) {
      return selectedFromOrganizationId.value != null;
    }
    return false;
  }

  void _applyReturnToOrigin() {
    if (transitType.value != TransitType.withinOrganization) return;
    final tags = assets
        .map((asset) => asset.tagCode.trim())
        .where((tag) => tag.isNotEmpty);
    LatestTransitedAssetModel? match;
    for (final tag in tags) {
      for (final item in _allLatest) {
        if (item.tagCode.trim().toLowerCase() == tag.toLowerCase() &&
            item.transitStatus.toLowerCase() == 'transited' &&
            item.isReturnable &&
            item.returnDate != null &&
            item.fromSection.isNotEmpty) {
          match = item;
          break;
        }
      }
      if (match != null) break;
    }
    if (match == null) return;

    TransitSectionModel? section;
    final originName = match.fromSection.toLowerCase();
    for (final item in fromSections) {
      if (item.name.toLowerCase() == originName) {
        section = item;
        break;
      }
    }
    if (section != null) {
      if (!toSections.any((item) => item.id == section!.id)) {
        toSections.add(section);
      }
      selectedToSectionId.value = section.id;
      _lockToSection = true;
    }
    isReturnable.value = false;
    returnDate.value = null;
    returnToOriginLocked.value = true;

    final remark = match.remark.trim().toLowerCase();
    if (remark.isNotEmpty) {
      TransitPurposeModel? purpose;
      for (final item in purposes) {
        if (!item.isOther && item.name.toLowerCase() == remark) {
          purpose = item;
          break;
        }
      }
      if (purpose != null) {
        selectedPurposeId.value = purpose.id;
        _lockPurpose = true;
      } else {
        selectedPurposeId.value = otherPurposeId;
        customRemarkController.text = match.remark.trim();
        _lockPurpose = true;
      }
    }

    if (match.contactName.isNotEmpty) {
      TransitEmployeeModel? contact;
      final contactName = match.contactName.toLowerCase();
      for (final item in contactPersons) {
        if (item.name.toLowerCase() == contactName) {
          contact = item;
          break;
        }
      }
      if (contact != null) {
        selectedContactId.value = contact.id;
        contactNumberController.text = contact.mobileNo.isNotEmpty
            ? contact.mobileNo
            : match.contactNumber;
        _lockContact = true;
      }
    }
  }

  void _clearReturnLock() {
    _lockToSection = false;
    _lockPurpose = false;
    _lockContact = false;
    returnToOriginLocked.value = false;
  }

  void _rebuildSectionLists() {
    final sections = _sectionsFor(selectedFromOrganizationId.value);
    fromSections.assignAll(sections);
    _rebuildToSections();
  }

  void _rebuildToSections() {
    final fromId = selectedFromSectionId.value;
    toSections.assignAll(fromSections.where((section) => section.id != fromId));
    if (selectedToSectionId.value != null &&
        !toSections.any((section) => section.id == selectedToSectionId.value)) {
      if (!_lockToSection) selectedToSectionId.value = null;
    }
  }

  void _rebuildToOrganizations() {
    final fromId = selectedFromOrganizationId.value;
    final groupId = _findOrg(fromId)?.orgGroupId;
    final filtered = _allOrganizations.where((org) {
      if (fromId != null && org.id == fromId) return false;
      if (groupId != null && org.orgGroupId != groupId) return false;
      return true;
    }).toList();
    _sortOrgs(filtered);
    toOrganizations.assignAll(filtered);
    if (selectedToOrganizationId.value != null &&
        !toOrganizations.any(
          (org) => org.id == selectedToOrganizationId.value,
        )) {
      selectedToOrganizationId.value = null;
    }
  }

  List<TransitSectionModel> _sectionsFor(int? orgId) {
    if (orgId == null) return const [];
    final matched = _allSections
        .where((section) => section.organizationId == orgId)
        .toList();
    if (matched.isNotEmpty) return matched;
    final anyHasOrg = _allSections.any(
      (section) => section.organizationId != null,
    );
    if (!anyHasOrg && orgId == _loginOrgId) return List.of(_allSections);
    return matched;
  }

  void _filterContacts(int? orgId) {
    if (orgId == null) {
      contactPersons.clear();
      return;
    }
    contactPersons.assignAll(
      _allEmployees.where((employee) => employee.orgId == orgId),
    );
  }

  TransitOrganizationModel? _findOrg(int? id) {
    if (id == null) return null;
    for (final org in _allOrganizations) {
      if (org.id == id) return org;
    }
    for (final org in fromOrganizations) {
      if (org.id == id) return org;
    }
    return null;
  }

  TransitEmployeeModel? _employeeById(int? id) {
    if (id == null) return null;
    for (final employee in _allEmployees) {
      if (employee.id == id) return employee;
    }
    return null;
  }

  TransitPurposeModel? _purposeById(int? id) {
    if (id == null) return null;
    for (final purpose in purposes) {
      if (purpose.id == id) return purpose;
    }
    return null;
  }

  bool _isValidContactNumber(String value) {
    if (transitType.value == TransitType.outsideOrganization) {
      return RegExp(r'^[6-9]\d{9}$').hasMatch(value);
    }
    return RegExp(r'^\d{6,15}$').hasMatch(value);
  }

  String _formatApiDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-${day}T00:00:00';
  }

  String? _nullIfEmpty(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  void _sortOrgs(List<TransitOrganizationModel> items) {
    items.sort((a, b) => _compareNames(a.name, b.name));
  }

  int _compareNames(String a, String b) =>
      a.toLowerCase().compareTo(b.toLowerCase());

  bool _isNotFound(DioException error) {
    if (error.response?.statusCode == 404) return true;
    final data = error.response?.data;
    if (data is Map && (data['status'] == 404 || data['Status'] == 404)) {
      return true;
    }
    return false;
  }

  String _dioMessage(DioException error, String fallback) {
    final data = error.response?.data;
    if (data is Map) {
      final message = data['message'] ?? data['Message'];
      if (message != null && message.toString().trim().isNotEmpty) {
        return message.toString();
      }
    }
    return fallback;
  }

  @override
  void onClose() {
    outsideOrganizationController.dispose();
    contactNameController.dispose();
    contactNumberController.dispose();
    customRemarkController.dispose();
    super.onClose();
  }
}
