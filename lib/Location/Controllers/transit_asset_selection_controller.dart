import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Location/Views/transit_asset_search_view.dart';
import 'package:midas/Location/location_repository.dart';
import 'package:midas/Shared/Models/app_permission_model.dart';
import 'package:midas/Shared/Services/secure_storage_service.dart';
import 'package:midas/Shared/Widgets/app_message_dialog.dart';
import 'package:midas/app/constants/app_strings.dart';
import 'package:midas/app/routes/app_routes.dart';

class TransitAssetSelectionController extends GetxController {
  TransitAssetSelectionController({
    required this.locationRepository,
    required this.secureStorage,
  });

  final LocationRepository locationRepository;
  final SecureStorageService secureStorage;

  final reportRows = <TransitReportRowModel>[].obs;
  final isLoadingReport = false.obs;

  @override
  void onInit() {
    super.onInit();
    _start();
  }

  Future<void> _start() async {
    final allowed = await secureStorage.hasPermission(
      AppPermission.transitAssetsLabel,
    );
    if (isClosed) return;
    if (!allowed) {
      await showAppMessageDialog(AppStrings.transitAccessDenied);
      if (Get.currentRoute == AppRoutes.transitAssetSelection) Get.back();
      return;
    }
    await loadReport();
  }

  Future<void> openAssetSearch() async {
    final asset = await openTransitAssetSearch(
      locationRepository: locationRepository,
      secureStorage: secureStorage,
    );
    if (asset == null || asset.tagCode.trim().isEmpty || isClosed) return;

    await Get.toNamed(
      AppRoutes.transitForm,
      arguments: TransitFormArguments(assets: [asset]),
    );
    if (isClosed) return;
    await loadReport();
  }

  Future<void> loadReport() async {
    final orgId = await secureStorage.orgId ?? 0;
    if (isClosed) return;
    if (orgId <= 0) {
      reportRows.clear();
      return;
    }

    isLoadingReport.value = true;
    try {
      final rows = await locationRepository.getTransitStockInReport(orgId: orgId);
      if (isClosed) return;
      reportRows.assignAll(rows);
    } on DioException catch (error) {
      if (isClosed) return;
      reportRows.clear();
      if (!_isNotFound(error)) {
        await showAppMessageDialog(
          _message(error, AppStrings.unableToLoadTransitReport),
        );
      }
    } catch (_) {
      if (isClosed) return;
      reportRows.clear();
      await showAppMessageDialog(AppStrings.unableToLoadTransitReport);
    } finally {
      if (!isClosed) isLoadingReport.value = false;
    }
  }

  bool _isNotFound(DioException error) {
    if (error.response?.statusCode == 404) return true;
    final data = error.response?.data;
    return data is Map && (data['status'] == 404 || data['Status'] == 404);
  }

  String _message(DioException error, String fallback) {
    final data = error.response?.data;
    if (data is Map) {
      final message = data['message'] ?? data['Message'];
      if (message != null && message.toString().trim().isNotEmpty) {
        return message.toString();
      }
    }
    return fallback;
  }
}
