import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Controllers/transit_asset_selection_controller.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Shared/Widgets/midas_toolbar_logo.dart';
import 'package:midas/app/constants/app_strings.dart';
import 'package:midas/app/theme/app_text_styles.dart';
import 'package:midas/app/theme/app_theme.dart';

class TransitAssetSelectionView extends GetView<TransitAssetSelectionController> {
  const TransitAssetSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  ElevatedButton.icon(
                    onPressed: controller.openAssetSearch,
                    icon: const Icon(Icons.search),
                    label: const Text(AppStrings.selectAsset),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    AppStrings.transitReport,
                    style: AppTextStyles.body(
                      color: const Color(0xFF212529),
                      weight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const _TransitReportList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransitReportList extends GetView<TransitAssetSelectionController> {
  const _TransitReportList();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingReport.value && controller.reportRows.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Center(child: CircularProgressIndicator()),
        );
      }
      if (controller.reportRows.isEmpty) {
        return Text(
          AppStrings.noTransitReport,
          style: AppTextStyles.body(color: Colors.black54),
        );
      }
      return Column(
        children: [
          for (final row in controller.reportRows) _ReportTile(row: row),
        ],
      );
    });
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.row});

  final TransitReportRowModel row;

  @override
  Widget build(BuildContext context) {
    final title = row.assetName.isNotEmpty
        ? row.assetName
        : row.tagCode.isNotEmpty
            ? row.tagCode
            : AppStrings.transit;
    final details = [
      if (row.tagCode.isNotEmpty && row.tagCode != title)
        '${AppStrings.tagCodeLabel}: ${row.tagCode}',
      if (row.serialNo.isNotEmpty) '${AppStrings.serialNo}: ${row.serialNo}',
      if (row.locationCode.isNotEmpty)
        '${AppStrings.locationCode}: ${row.locationCode}',
      if (row.status.isNotEmpty) row.status,
    ];
    final fallback = details.isEmpty
        ? row.values.values.take(4).join('  •  ')
        : details.join('\n');

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE6E8EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.body(weight: FontWeight.w700),
          ),
          if (fallback.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              fallback,
              style: AppTextStyles.body(color: Colors.black54),
            ),
          ],
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppTheme.primary,
      padding: const EdgeInsets.fromLTRB(8, 4, 16, 20),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const Expanded(
                child: Center(child: MidasToolbarLogo(height: 34)),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.transit,
            textAlign: TextAlign.center,
            style: AppTextStyles.loginTitle(),
          ),
        ],
      ),
    );
  }
}
