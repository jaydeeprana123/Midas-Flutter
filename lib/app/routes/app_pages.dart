import 'package:get/get.dart';
import 'package:midas/Audit/Controllers/audit_assets_controller.dart';
import 'package:midas/SearchAsset/Controllers/search_asset_controller.dart';
import 'package:midas/SearchAsset/Controllers/search_asset_lookup_controller.dart';
import 'package:midas/SearchAsset/Views/search_asset_lookup_view.dart';
import 'package:midas/SearchAsset/Views/search_asset_view.dart';
import 'package:midas/SearchAsset/search_asset_repository.dart';
import 'package:midas/Audit/Views/audit_assets_view.dart';
import 'package:midas/Audit/audit_repository.dart';
import 'package:midas/AssetTag/Controllers/asset_search_controller.dart';
import 'package:midas/AssetTag/Controllers/assign_asset_tag_controller.dart';
import 'package:midas/AssetTag/Controllers/deassign_asset_tag_controller.dart';
import 'package:midas/AssetTag/Controllers/identify_asset_controller.dart';
import 'package:midas/AssetTag/Views/asset_search_view.dart';
import 'package:midas/AssetTag/Views/assign_asset_tag_view.dart';
import 'package:midas/AssetTag/Views/deassign_asset_tag_view.dart';
import 'package:midas/AssetTag/Views/identify_asset_view.dart';
import 'package:midas/AssetTag/asset_repository.dart';
import 'package:midas/Equipment/Controllers/delink_equipment_tag_controller.dart';
import 'package:midas/Equipment/Controllers/identify_equipment_controller.dart';
import 'package:midas/Equipment/Controllers/link_equipment_tag_controller.dart';
import 'package:midas/Equipment/Controllers/search_equipment_controller.dart';
import 'package:midas/Equipment/Controllers/search_equipment_find_controller.dart';
import 'package:midas/Equipment/Controllers/search_tagged_equipment_controller.dart';
import 'package:midas/Equipment/Views/delink_equipment_tag_view.dart';
import 'package:midas/Equipment/Views/identify_equipment_view.dart';
import 'package:midas/Equipment/Views/link_equipment_tag_view.dart';
import 'package:midas/Equipment/Views/search_equipment_find_view.dart';
import 'package:midas/Equipment/Views/search_equipment_view.dart';
import 'package:midas/Equipment/Views/search_tagged_equipment_view.dart';
import 'package:midas/Equipment/equipment_repository.dart';
import 'package:midas/Material/Controllers/assign_material_location_tag_controller.dart';
import 'package:midas/Material/Controllers/assign_material_tag_controller.dart';
import 'package:midas/Material/Controllers/identify_material_controller.dart';
import 'package:midas/Material/Controllers/material_multi_select_search_controller.dart';
import 'package:midas/Material/Controllers/material_search_controller.dart';
import 'package:midas/Material/Controllers/search_material_controller.dart';
import 'package:midas/Material/Controllers/search_material_lookup_controller.dart';
import 'package:midas/Material/Controllers/unassign_material_tag_controller.dart';
import 'package:midas/Material/Views/assign_material_location_tag_view.dart';
import 'package:midas/Material/Views/assign_material_tag_view.dart';
import 'package:midas/Material/Views/identify_material_view.dart';
import 'package:midas/Material/Views/material_multi_select_search_view.dart';
import 'package:midas/Material/Views/material_search_view.dart';
import 'package:midas/Material/Views/search_material_lookup_view.dart';
import 'package:midas/Material/Views/search_material_view.dart';
import 'package:midas/Material/Views/unassign_material_tag_view.dart';
import 'package:midas/Material/Services/material_sqlite_service.dart';
import 'package:midas/Material/Services/material_unassign_sync_service.dart';
import 'package:midas/Material/Services/network_connectivity_service.dart';
import 'package:midas/Material/material_repository.dart';
import 'package:midas/MaterialIssueNote/Controllers/material_issue_note_controller.dart';
import 'package:midas/MaterialIssueNote/Views/material_issue_note_view.dart';
import 'package:midas/MaterialIssueNote/material_issue_note_repository.dart';
import 'package:midas/Location/Controllers/assign_location_tag_controller.dart';
import 'package:midas/Location/Controllers/change_location_by_asset_controller.dart';
import 'package:midas/Location/Controllers/change_location_by_location_controller.dart';
import 'package:midas/Location/Controllers/change_location_by_material_controller.dart';
import 'package:midas/Location/Controllers/transit_asset_selection_controller.dart';
import 'package:midas/Location/Controllers/transit_form_controller.dart';
import 'package:midas/Location/Views/assign_location_tag_view.dart';
import 'package:midas/Location/Views/change_location_by_asset_view.dart';
import 'package:midas/Location/Views/change_location_by_location_view.dart';
import 'package:midas/Location/Views/change_location_by_material_view.dart';
import 'package:midas/Location/Views/transit_asset_selection_view.dart';
import 'package:midas/Location/Views/transit_form_view.dart';
import 'package:midas/Location/Views/scan_asset_qr_change_location_view.dart';
import 'package:midas/Location/Views/scan_material_qr_change_location_view.dart';
import 'package:midas/Location/location_repository.dart';
import 'package:midas/Auth/Controllers/login_controller.dart';
import 'package:midas/Auth/Controllers/splash_controller.dart';
import 'package:midas/Auth/Views/login_view.dart';
import 'package:midas/Auth/Views/splash_view.dart';
import 'package:midas/Auth/auth_repository.dart';
import 'package:midas/Auth/system_repository.dart';
import 'package:midas/Home/Controllers/home_controller.dart';
import 'package:midas/Home/Controllers/rfid_frequency_controller.dart';
import 'package:midas/Home/Views/home_view.dart';
import 'package:midas/Home/Views/rfid_frequency_view.dart';
import 'package:midas/Shared/Services/api_client.dart';
import 'package:midas/Shared/Services/device_service.dart';
import 'package:midas/Shared/Services/job_card_download_service.dart';
import 'package:midas/Shared/Services/local_storage_service.dart';
import 'package:midas/Shared/Services/location_service.dart';
import 'package:midas/Shared/Services/rfid_service.dart';
import 'package:midas/Shared/Services/secure_storage_service.dart';
import 'package:midas/app/routes/app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: BindingsBuilder(() {
        Get.put(
          SplashController(
            systemRepository: Get.find<SystemRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
            apiClient: Get.find<ApiClient>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => LoginController(
            authRepository: Get.find<AuthRepository>(),
            systemRepository: Get.find<SystemRepository>(),
            deviceService: Get.find<DeviceService>(),
            storageService: Get.find<LocalStorageService>(),
            secureStorage: Get.find<SecureStorageService>(),
            apiClient: Get.find<ApiClient>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => HomeController(
            authRepository: Get.find<AuthRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
            apiClient: Get.find<ApiClient>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.rfidFrequency,
      page: () => const RfidFrequencyView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => RfidFrequencyController(
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.assignAssetTag,
      page: () => const AssignAssetTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AssignAssetTagController(
            assetRepository: Get.find<AssetRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.deAssignAssetTag,
      page: () => const DeassignAssetTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => DeassignAssetTagController(
            assetRepository: Get.find<AssetRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.assignLocationTag,
      page: () => const AssignLocationTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AssignLocationTagController(
            locationRepository: Get.find<LocationRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.changeLocationByLocation,
      page: () => const ChangeLocationByLocationView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => ChangeLocationByLocationController(
            locationRepository: Get.find<LocationRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.changeLocationByAsset,
      page: () => const ChangeLocationByAssetView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => ChangeLocationByAssetController(
            locationRepository: Get.find<LocationRepository>(),
            assetRepository: Get.find<AssetRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.scanAssetForChangeLocation,
      page: () => const ScanAssetQrChangeLocationView(),
    ),
    GetPage(
      name: AppRoutes.changeLocationByMaterial,
      page: () => const ChangeLocationByMaterialView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => ChangeLocationByMaterialController(
            locationRepository: Get.find<LocationRepository>(),
            materialRepository: Get.find<MaterialRepository>(),
            rfidService: Get.find<RfidService>(),
            secureStorage: Get.find<SecureStorageService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.scanMaterialForChangeLocation,
      page: () => const ScanMaterialQrChangeLocationView(),
    ),
    GetPage(
      name: AppRoutes.transitAssetSelection,
      page: () => const TransitAssetSelectionView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => TransitAssetSelectionController(
            locationRepository: Get.find<LocationRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
          ),
          fenix: true,
        );
      }),
    ),
    GetPage(
      name: AppRoutes.transitForm,
      page: () => const TransitFormView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => TransitFormController(
            locationRepository: Get.find<LocationRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
          ),
          fenix: true,
        );
      }),
    ),
    GetPage(
      name: AppRoutes.identifyAsset,
      page: () => const IdentifyAssetView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => IdentifyAssetController(
            assetRepository: Get.find<AssetRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.auditAssets,
      page: () => const AuditAssetsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AuditAssetsController(
            auditRepository: Get.find<AuditRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchAsset,
      page: () => const SearchAssetView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchAssetController(
            searchAssetRepository: Get.find<SearchAssetRepository>(),
            rfidService: Get.find<RfidService>(),
            locationService: Get.find<LocationService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchAssetLookup,
      page: () => const SearchAssetLookupView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchAssetLookupController(
            searchAssetRepository: Get.find<SearchAssetRepository>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.linkEquipmentTag,
      page: () => const LinkEquipmentTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => LinkEquipmentTagController(
            equipmentRepository: Get.find<EquipmentRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchEquipment,
      page: () => const SearchEquipmentView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchEquipmentController(
            equipmentRepository: Get.find<EquipmentRepository>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.delinkEquipmentTag,
      page: () => const DelinkEquipmentTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => DelinkEquipmentTagController(
            equipmentRepository: Get.find<EquipmentRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.identifyEquipment,
      page: () => const IdentifyEquipmentView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => IdentifyEquipmentController(
            equipmentRepository: Get.find<EquipmentRepository>(),
            rfidService: Get.find<RfidService>(),
            localStorage: Get.find<LocalStorageService>(),
            secureStorage: Get.find<SecureStorageService>(),
            jobCardDownloadService: Get.find<JobCardDownloadService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchEquipmentFind,
      page: () => const SearchEquipmentFindView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchEquipmentFindController(
            equipmentRepository: Get.find<EquipmentRepository>(),
            rfidService: Get.find<RfidService>(),
            locationService: Get.find<LocationService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchTaggedEquipment,
      page: () => const SearchTaggedEquipmentView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchTaggedEquipmentController(
            equipmentRepository: Get.find<EquipmentRepository>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.assignMaterialTag,
      page: () => const AssignMaterialTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AssignMaterialTagController(
            materialRepository: Get.find<MaterialRepository>(),
            rfidService: Get.find<RfidService>(),
            sqliteService: Get.find<MaterialSqliteService>(),
            connectivityService: Get.find<NetworkConnectivityService>(),
            syncService: Get.find<MaterialUnassignSyncService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.unassignMaterialTag,
      page: () => const UnassignMaterialTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => UnassignMaterialTagController(
            materialRepository: Get.find<MaterialRepository>(),
            rfidService: Get.find<RfidService>(),
            sqliteService: Get.find<MaterialSqliteService>(),
            connectivityService: Get.find<NetworkConnectivityService>(),
            syncService: Get.find<MaterialUnassignSyncService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.assignMaterialLocationTag,
      page: () => const AssignMaterialLocationTagView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AssignMaterialLocationTagController(
            materialRepository: Get.find<MaterialRepository>(),
            rfidService: Get.find<RfidService>(),
            sqliteService: Get.find<MaterialSqliteService>(),
            connectivityService: Get.find<NetworkConnectivityService>(),
            syncService: Get.find<MaterialUnassignSyncService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.materialSearch,
      page: () => const MaterialSearchView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MaterialSearchController());
      }),
    ),
    GetPage(
      name: AppRoutes.materialMultiSelectSearch,
      page: () => const MaterialMultiSelectSearchView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MaterialMultiSelectSearchController());
      }),
    ),
    GetPage(
      name: AppRoutes.searchMaterial,
      page: () => const SearchMaterialView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchMaterialController(
            rfidService: Get.find<RfidService>(),
            locationService: Get.find<LocationService>(),
            sqliteService: Get.find<MaterialSqliteService>(),
            connectivityService: Get.find<NetworkConnectivityService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.searchMaterialLookup,
      page: () => const SearchMaterialLookupView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => SearchMaterialLookupController(
            materialRepository: Get.find<MaterialRepository>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.identifyMaterial,
      page: () => const IdentifyMaterialView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => IdentifyMaterialController(
            materialRepository: Get.find<MaterialRepository>(),
            rfidService: Get.find<RfidService>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.materialIssueNote,
      page: () => const MaterialIssueNoteView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => MaterialIssueNoteController(
            repository: Get.find<MaterialIssueNoteRepository>(),
          ),
        );
      }),
    ),
    GetPage(
      name: AppRoutes.assetSearch,
      page: () => const AssetSearchView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(
          () => AssetSearchController(
            assetRepository: Get.find<AssetRepository>(),
            secureStorage: Get.find<SecureStorageService>(),
          ),
        );
      }),
    ),
  ];
}
