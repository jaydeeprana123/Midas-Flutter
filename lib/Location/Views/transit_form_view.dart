import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Controllers/transit_form_controller.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/app/constants/app_strings.dart';
import 'package:midas/app/routes/app_routes.dart';
import 'package:midas/app/theme/app_text_styles.dart';
import 'package:midas/app/theme/app_theme.dart';

class TransitFormView extends GetView<TransitFormController> {
  const TransitFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _TitleBar(),
                const SizedBox(height: 16),
                _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _AssetInformation(),
                      const SizedBox(height: 18),
                      const _ReturnOriginBanner(),
                      const _MultipleOrganizationBanner(),
                      const _TransitFields(),
                      const _CustomRemarkField(),
                      const SizedBox(height: 18),
                      const _ActionButtons(),
                    ],
                  ),
                ),
                const _LatestTransitSection(),
                const _TransitReportSection(),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final breadcrumb = _Breadcrumb();
        final title = Text(
          AppStrings.transitForm,
          style: AppTextStyles.loginTitle(color: const Color(0xFF212529))
              .copyWith(fontSize: 28),
        );
        if (constraints.maxWidth < 760) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              title,
              const SizedBox(height: 8),
              breadcrumb,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            title,
            const Spacer(),
            breadcrumb,
          ],
        );
      },
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final quiet = AppTextStyles.body(color: const Color(0xFF6C757D));
    final current = AppTextStyles.body(
      color: const Color(0xFF212529),
      weight: FontWeight.w600,
    );
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _Crumb(
          label: AppStrings.home,
          onTap: () => Get.until(
            (route) => route.settings.name == AppRoutes.home || route.isFirst,
          ),
        ),
        Text(' / ', style: quiet),
        Text(AppStrings.operations, style: quiet),
        Text(' / ', style: quiet),
        _Crumb(label: AppStrings.changeLocation, onTap: Get.back),
        Text(' / ', style: quiet),
        Text(AppStrings.transitForm, style: current),
      ],
    );
  }
}

class _Crumb extends StatelessWidget {
  const _Crumb({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        label,
        style: AppTextStyles.body(color: AppTheme.primary),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE6E8EB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _AssetInformation extends GetView<TransitFormController> {
  const _AssetInformation();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final rows = controller.assets;
      return Container(
        decoration: BoxDecoration(
          color: const Color(0xFFD9F3FB),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFB7E4F3)),
        ),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.info, color: Color(0xFF0DCAF0), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppStrings.assetInformation,
                    style: AppTextStyles.body(
                      color: const Color(0xFF0B7285),
                      weight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: controller.isSubmitting.value
                      ? null
                      : controller.changeAsset,
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.primary,
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: const Size(0, 32),
                    textStyle: AppTextStyles.body(weight: FontWeight.w700),
                  ),
                  child: const Text(AppStrings.changeAsset),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 760),
                child: DataTable(
                  headingRowHeight: 36,
                  dataRowMinHeight: 36,
                  dataRowMaxHeight: 48,
                  columnSpacing: 24,
                  horizontalMargin: 8,
                  headingTextStyle: AppTextStyles.body(
                    color: const Color(0xFF212529),
                    weight: FontWeight.w700,
                  ),
                  columns: const [
                    DataColumn(label: Text(AppStrings.srNo)),
                    DataColumn(label: Text(AppStrings.assetName)),
                    DataColumn(label: Text(AppStrings.tagCodeLabel)),
                    DataColumn(label: Text(AppStrings.assetCode)),
                    DataColumn(label: Text(AppStrings.serialNo)),
                    DataColumn(label: Text(AppStrings.locationCode)),
                  ],
                  rows: [
                    for (var index = 0; index < rows.length; index++)
                      DataRow(
                        cells: [
                          DataCell(Text('${index + 1}')),
                          DataCell(Text(_value(rows[index].assetName))),
                          DataCell(
                            Text(
                              _value(rows[index].tagCode),
                              style: AppTextStyles.body(
                                color: AppTheme.primary,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DataCell(Text(_value(rows[index].assetCode))),
                          DataCell(Text(_value(rows[index].serialNo))),
                          DataCell(Text(_value(rows[index].locationCode))),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  String _value(String value) => value.trim().isEmpty ? '-' : value.trim();
}

class _ReturnOriginBanner extends GetView<TransitFormController> {
  const _ReturnOriginBanner();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.returnToOriginLocked.value) return const SizedBox.shrink();
      return Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF3CD),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFFFEEBA)),
        ),
        child: Text(
          AppStrings.assetMustReturnToOriginalSection,
          style: AppTextStyles.body(color: const Color(0xFF856404)),
        ),
      );
    });
  }
}

class _MultipleOrganizationBanner extends GetView<TransitFormController> {
  const _MultipleOrganizationBanner();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.hasMultipleOrganizations.value) {
        return const SizedBox.shrink();
      }
      return Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8D7DA),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFF5C2C7)),
        ),
        child: Text(
          AppStrings.multipleOrganizationsWarning,
          style: AppTextStyles.body(color: const Color(0xFF842029)),
        ),
      );
    });
  }
}

class _TransitFields extends GetView<TransitFormController> {
  const _TransitFields();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final type = controller.transitType.value;
      final fields = <Widget>[
        _Field(
          label: AppStrings.transitType,
          required: true,
          child: _stringDropdown(
            value: type.label,
            hint: AppStrings.transitType,
            items: [
              for (final item in TransitType.values) item.label,
            ],
            onChanged: (value) {
              if (value == null) return;
              controller.onTransitTypeChanged(
                TransitType.values.firstWhere((item) => item.label == value),
              );
            },
          ),
        ),
        _Field(
          label: AppStrings.fromOrganization,
          required: true,
          child: _idDropdown(
            value: controller.selectedFromOrganizationId.value,
            hint: AppStrings.selectFromOrganization,
            error: controller.fromOrganizationError,
            items: [
              for (final org in controller.fromOrganizations)
                (id: org.id, label: org.name),
            ],
            onChanged: controller.onFromOrganizationChanged,
          ),
        ),
        _Field(
          label: AppStrings.fromSection,
          required: true,
          child: _idDropdown(
            value: controller.selectedFromSectionId.value,
            hint: AppStrings.selectFromSection,
            error: controller.fromSectionError,
            items: [
              for (final section in controller.fromSections)
                (id: section.id, label: section.name),
            ],
            onChanged: controller.lockToSection
                ? null
                : controller.onFromSectionChanged,
          ),
        ),
      ];

      if (type == TransitType.withinOrganization) {
        fields.add(
          _Field(
            label: AppStrings.toSection,
            required: true,
            child: _idDropdown(
              value: controller.selectedToSectionId.value,
              hint: AppStrings.selectToSection,
              error: controller.toSectionError,
              items: [
                for (final section in controller.toSections)
                  (id: section.id, label: section.name),
              ],
              onChanged: controller.lockToSection
                  ? null
                  : controller.onToSectionChanged,
            ),
          ),
        );
      } else if (type == TransitType.withinOrganizationGroup) {
        fields.add(
          _Field(
            label: AppStrings.toOrganization,
            required: true,
            child: _idDropdown(
              value: controller.selectedToOrganizationId.value,
              hint: AppStrings.selectToOrganization,
              error: controller.toOrganizationError,
              items: [
                for (final org in controller.toOrganizations)
                  (id: org.id, label: org.name),
              ],
              onChanged: controller.onToOrganizationChanged,
            ),
          ),
        );
      } else {
        fields.addAll([
          _Field(
            label: AppStrings.outsideOrganizationName,
            required: true,
            child: TextField(
              controller: controller.outsideOrganizationController,
              maxLength: 100,
              style: AppTextStyles.body(),
              decoration: _decoration(
                hint: AppStrings.enterOutsideOrganizationName,
                error: controller.outsideNameError,
              ).copyWith(counterText: ''),
            ),
          ),
          _Field(
            label: AppStrings.outsideType,
            required: true,
            child: _stringDropdown(
              value: controller.selectedOutsideType.value,
              hint: AppStrings.selectOutsideType,
              error: controller.outsideTypeError,
              items: transitOutsideTypes,
              onChanged: controller.onOutsideTypeChanged,
            ),
          ),
          _Field(
            label: AppStrings.contactName,
            required: true,
            child: TextField(
              controller: controller.contactNameController,
              maxLength: 50,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z .\-]')),
              ],
              style: AppTextStyles.body(),
              decoration: _decoration(
                hint: AppStrings.enterContactName,
                error: controller.contactNameError,
              ).copyWith(counterText: ''),
            ),
          ),
        ]);
      }

      if (type != TransitType.outsideOrganization) {
        final contactEnabled = controller.contactPersonEnabled;
        fields.add(
          _Field(
            label: AppStrings.contactPerson,
            required: true,
            child: _idDropdown(
              value: controller.selectedContactId.value,
              hint: contactEnabled
                  ? AppStrings.selectContactPerson
                  : type == TransitType.withinOrganizationGroup
                      ? AppStrings.selectToOrganizationFirst
                      : AppStrings.selectFromOrganizationFirst,
              error: controller.contactPersonError,
              items: [
                for (final person in controller.contactPersons)
                  (id: person.id, label: person.menuLabel),
              ],
              onChanged: contactEnabled ? controller.onContactChanged : null,
            ),
          ),
        );
      }

      fields.add(
        _Field(
          label: AppStrings.contactNumber,
          child: TextField(
            controller: controller.contactNumberController,
            readOnly: !controller.contactNumberEditable,
            keyboardType: TextInputType.phone,
            maxLength: controller.contactNumberEditable ? 10 : null,
            inputFormatters: controller.contactNumberEditable
                ? [FilteringTextInputFormatter.digitsOnly]
                : const [],
            style: AppTextStyles.body(),
            decoration: _decoration(
              hint: AppStrings.enterContactNumber,
              enabled: controller.contactNumberEditable,
              error: controller.contactNumberError,
            ).copyWith(counterText: ''),
          ),
        ),
      );

      fields.add(
        _Field(
          label: AppStrings.purpose,
          required: true,
          child: _idDropdown(
            value: controller.selectedPurposeId.value,
            hint: AppStrings.selectPurpose,
            error: controller.purposeError,
            items: [
              for (final purpose in controller.purposes)
                (id: purpose.id, label: purpose.name),
            ],
            onChanged:
                controller.lockPurpose ? null : controller.onPurposeChanged,
          ),
        ),
      );

      if (!controller.returnToOriginLocked.value) {
        fields.add(const _ReturnableField());
        fields.add(const _ReturnDateField());
      }

      return _FieldGrid(children: fields);
    });
  }
}

class _ReturnableField extends GetView<TransitFormController> {
  const _ReturnableField();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.only(top: 28),
        child: Row(
          children: [
            Checkbox(
              value: controller.isReturnable.value,
              activeColor: AppTheme.primary,
              onChanged: (value) =>
                  controller.onReturnableChanged(value ?? false),
            ),
            Text(
              AppStrings.isReturnable,
              style: AppTextStyles.body(weight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReturnDateField extends GetView<TransitFormController> {
  const _ReturnDateField();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final enabled = controller.showReturnDate;
      return _Field(
        label: AppStrings.expectedReturnDate,
        required: enabled,
        child: InkWell(
          onTap: enabled ? () => controller.pickReturnDate(context) : null,
          child: InputDecorator(
            decoration: _decoration(
              hint: AppStrings.datePlaceholder,
              enabled: enabled,
              error: controller.returnDateError,
              suffix: const Icon(Icons.calendar_today_outlined, size: 18),
            ),
            isEmpty: !enabled || controller.returnDateText.isEmpty,
            child: Text(
              enabled ? controller.returnDateText : '',
              style: AppTextStyles.body(),
            ),
          ),
        ),
      );
    });
  }
}

class _CustomRemarkField extends GetView<TransitFormController> {
  const _CustomRemarkField();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.selectedPurposeId.value != otherPurposeId) {
        return const SizedBox.shrink();
      }
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: _Field(
          label: AppStrings.customRemark,
          required: true,
          child: TextField(
            controller: controller.customRemarkController,
            maxLength: 500,
            maxLines: 3,
            readOnly: controller.lockPurpose,
            style: AppTextStyles.body(),
            decoration: _decoration(
              hint: AppStrings.enterRemark,
              enabled: !controller.lockPurpose,
              error: controller.customRemarkError,
            ),
          ),
        ),
      );
    });
  }
}

class _ActionButtons extends GetView<TransitFormController> {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(6));
    final style = OutlinedButton.styleFrom(
      foregroundColor: AppTheme.primary,
      side: const BorderSide(color: AppTheme.primary, width: 1.4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: shape,
      textStyle: AppTextStyles.body(weight: FontWeight.w600),
    );
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        OutlinedButton.icon(
          style: style,
          onPressed: Get.back,
          icon: const Icon(Icons.reply, size: 18),
          label: const Text(AppStrings.returnToForm),
        ),
        Obx(
          () => OutlinedButton.icon(
            style: style,
            onPressed: controller.isSubmitting.value
                ? null
                : controller.createTransit,
            icon: controller.isSubmitting.value
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send, size: 18),
            label: const Text(AppStrings.createTransit),
          ),
        ),
      ],
    );
  }
}

class _LatestTransitSection extends GetView<TransitFormController> {
  const _LatestTransitSection();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final rows = controller.latestTransits;
      if (rows.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: _Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.latestTransit,
                style: AppTextStyles.body(weight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              for (final row in rows) _LatestTransitTile(asset: row),
            ],
          ),
        ),
      );
    });
  }
}

class _LatestTransitTile extends GetView<TransitFormController> {
  const _LatestTransitTile({required this.asset});

  final LatestTransitedAssetModel asset;

  @override
  Widget build(BuildContext context) {
    final destination = asset.toSection.isNotEmpty
        ? asset.toSection
        : asset.toOrganization.isNotEmpty
            ? asset.toOrganization
            : asset.outsideOrganizationName;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  asset.assetName.isEmpty ? asset.tagCode : asset.assetName,
                  style: AppTextStyles.body(weight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  '${asset.tagCode}  •  ${asset.transitStatus}'
                  '${destination.isEmpty ? '' : '  •  $destination'}',
                  style: AppTextStyles.body(color: Colors.black54),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: controller.isUpdatingStatus.value
                ? null
                : () => _pickStatus(context),
            child: const Text(AppStrings.updateStatus),
          ),
        ],
      ),
    );
  }

  Future<void> _pickStatus(BuildContext context) async {
    final current = transitStatusOptions.contains(asset.transitStatus)
        ? asset.transitStatus
        : null;
    final selected = await showDialog<String>(
      context: context,
      builder: (context) {
        var value = current;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text(AppStrings.updateTransitStatus),
              content: DropdownButtonFormField<String>(
                key: ValueKey('status-$value'),
                initialValue: value,
                isExpanded: true,
                decoration: _decoration(hint: AppStrings.selectStatus),
                items: [
                  for (final status in transitStatusOptions)
                    DropdownMenuItem(value: status, child: Text(status)),
                ],
                onChanged: (next) => setState(() => value = next),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(AppStrings.cancel),
                ),
                TextButton(
                  onPressed: value == null
                      ? null
                      : () => Navigator.pop(context, value),
                  child: const Text(AppStrings.update),
                ),
              ],
            );
          },
        );
      },
    );
    if (selected != null && selected.isNotEmpty) {
      await controller.updateStatus(asset, selected);
    }
  }
}

class _TransitReportSection extends GetView<TransitFormController> {
  const _TransitReportSection();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final rows = controller.reportRows;
      if (rows.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: _Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.transitReport,
                style: AppTextStyles.body(weight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              for (final row in rows.take(20))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    [
                      row.assetName,
                      row.tagCode,
                      row.serialNo,
                      row.status,
                    ].where((part) => part.isNotEmpty).join('  •  '),
                    style: AppTextStyles.body(),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}

class _FieldGrid extends StatelessWidget {
  const _FieldGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 980
            ? 3
            : constraints.maxWidth >= 640
                ? 2
                : 1;
        const gap = 16.0;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: 16,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.child,
    this.required = false,
  });

  final String label;
  final Widget child;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text.rich(
            TextSpan(
              text: label,
              style: AppTextStyles.body(
                color: const Color(0xFF495057),
                weight: FontWeight.w600,
              ),
              children: [
                if (required)
                  const TextSpan(
                    text: ' *',
                    style: TextStyle(color: Color(0xFFDC3545)),
                  ),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}

Widget _idDropdown({
  required int? value,
  required String hint,
  required List<({int id, String label})> items,
  required ValueChanged<int?>? onChanged,
  String? error,
}) {
  if (items.isEmpty) {
    return TextField(
      enabled: false,
      decoration: _decoration(hint: hint, enabled: false, error: error),
    );
  }
  final safeValue = items.any((item) => item.id == value) ? value : null;
  return DropdownButtonFormField<int>(
    key: ValueKey('id-$hint-$safeValue-${items.length}-${onChanged != null}'),
    initialValue: safeValue,
    isExpanded: true,
    decoration: _decoration(
      hint: hint,
      enabled: onChanged != null,
      error: error,
    ),
    items: [
      for (final item in items)
        DropdownMenuItem<int>(
          value: item.id,
          child: Text(
            item.label,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body(),
          ),
        ),
    ],
    onChanged: onChanged,
  );
}

Widget _stringDropdown({
  required String? value,
  required String hint,
  required List<String> items,
  required ValueChanged<String?>? onChanged,
  String? error,
}) {
  final safeValue = items.contains(value) ? value : null;
  return DropdownButtonFormField<String>(
    key: ValueKey('text-$hint-$safeValue-${items.length}-${onChanged != null}'),
    initialValue: safeValue,
    isExpanded: true,
    decoration: _decoration(
      hint: hint,
      enabled: onChanged != null,
      error: error,
    ),
    items: [
      for (final item in items)
        DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body(),
          ),
        ),
    ],
    onChanged: onChanged,
  );
}

InputDecoration _decoration({
  required String hint,
  bool enabled = true,
  String? error,
  Widget? suffix,
}) {
  const radius = BorderRadius.all(Radius.circular(6));
  final border = OutlineInputBorder(
    borderRadius: radius,
    borderSide: const BorderSide(color: Color(0xFFCED4DA)),
  );
  return InputDecoration(
    hintText: hint,
    errorText: error,
    filled: true,
    fillColor: enabled ? Colors.white : const Color(0xFFE9ECEF),
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    suffixIcon: suffix,
    border: border,
    enabledBorder: border,
    disabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: const BorderSide(color: AppTheme.primary, width: 1.4),
    ),
    errorBorder: border.copyWith(
      borderSide: const BorderSide(color: Color(0xFFDC3545)),
    ),
    focusedErrorBorder: border.copyWith(
      borderSide: const BorderSide(color: Color(0xFFDC3545)),
    ),
  );
}
