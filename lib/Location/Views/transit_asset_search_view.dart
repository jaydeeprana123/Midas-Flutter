import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Controllers/transit_asset_search_controller.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Location/location_repository.dart';
import 'package:midas/Shared/Services/secure_storage_service.dart';
import 'package:midas/app/constants/app_strings.dart';
import 'package:midas/app/theme/app_text_styles.dart';
import 'package:midas/app/theme/app_theme.dart';

Future<TransitAssetModel?> openTransitAssetSearch({
  required LocationRepository locationRepository,
  required SecureStorageService secureStorage,
}) async {
  if (Get.isRegistered<TransitAssetSearchController>()) {
    await Get.delete<TransitAssetSearchController>(force: true);
  }
  return Get.to<TransitAssetModel>(
    () => const TransitAssetSearchView(),
    binding: BindingsBuilder(() {
      Get.lazyPut(
        () => TransitAssetSearchController(
          locationRepository: locationRepository,
          secureStorage: secureStorage,
        ),
        fenix: true,
      );
    }),
  );
}

class TransitAssetSearchView extends GetView<TransitAssetSearchController> {
  const TransitAssetSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 12, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  ),
                  Expanded(
                    child: TextField(
                      controller: controller.searchController,
                      autofocus: true,
                      onChanged: controller.onQueryChanged,
                      style: AppTextStyles.body(color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: AppStrings.assetNameCodeOrTagCode,
                        prefixIcon: const Icon(Icons.search),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppTheme.primary,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppTheme.primary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Expanded(child: _ResultsList()),
          ],
        ),
      ),
    );
  }
}

class _ResultsList extends GetView<TransitAssetSearchController> {
  const _ResultsList();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.results.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }
      if (controller.results.isEmpty) {
        return Center(
          child: Text(
            controller.hasQuery.value
                ? AppStrings.noAssetsFound
                : AppStrings.typeToSearchAssets,
            style: AppTextStyles.body(color: Colors.black54),
          ),
        );
      }
      return ListView.separated(
        itemCount: controller.results.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final asset = controller.results[index];
          return ListTile(
            title: Text(
              asset.displayLabel,
              style: AppTextStyles.body(
                color: Colors.black87,
                weight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              _subtitle(asset),
              style: AppTextStyles.body(color: Colors.black54),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            onTap: () => controller.selectAsset(asset),
          );
        },
      );
    });
  }

  String _subtitle(TransitAssetModel asset) {
    final parts = <String>[
      if (asset.tagCode.trim().isNotEmpty)
        '${AppStrings.tagCodeLabel}: ${asset.tagCode.trim()}',
      if (asset.serialNo.trim().isNotEmpty)
        '${AppStrings.serialNo}: ${asset.serialNo.trim()}',
      if (asset.locationCode.trim().isNotEmpty)
        '${AppStrings.locationCode}: ${asset.locationCode.trim()}',
    ];
    return parts.join('  •  ');
  }
}
