import 'package:flutter/material.dart';
import 'package:midas/Shared/Models/app_permission_model.dart';
import 'package:midas/app/constants/app_strings.dart';
import 'package:midas/app/routes/app_routes.dart';

enum AppMenuSection { assets, equipments, materials }

class AppMenuItem {
  const AppMenuItem({
    required this.permissionLabel,
    required this.title,
    required this.icon,
    required this.section,
    this.showInDrawer = true,
    this.showOnHome = true,
    this.route,
  });

  final String permissionLabel;
  final String title;
  final IconData icon;
  final AppMenuSection section;
  final bool showInDrawer;
  final bool showOnHome;

  /// Named route to open when this menu item is tapped. `null` means the
  /// feature is not wired up yet.
  final String? route;
}

class AppMenuConfig {
  AppMenuConfig._();

  static const dashboard = AppMenuItem(
    permissionLabel: '__dashboard__',
    title: AppStrings.dashboard,
    icon: Icons.home,
    section: AppMenuSection.assets,
    showOnHome: false,
  );

  static const items = <AppMenuItem>[
    AppMenuItem(
      permissionLabel: 'Assign QR Asset',
      title: AppStrings.assignAssetTag,
      icon: Icons.qr_code_scanner,
      section: AppMenuSection.assets,
      route: AppRoutes.assignAssetTag,
    ),
    AppMenuItem(
      permissionLabel: 'DeAssign QR Asset',
      title: AppStrings.deAssignAssetTag,
      icon: Icons.qr_code_2,
      section: AppMenuSection.assets,
      route: AppRoutes.deAssignAssetTag,
    ),
    AppMenuItem(
      permissionLabel: 'Assign Location',
      title: AppStrings.assignLocationTag,
      icon: Icons.map,
      section: AppMenuSection.assets,
      route: AppRoutes.assignLocationTag,
    ),
    AppMenuItem(
      permissionLabel: 'Change Location By Location',
      title: AppStrings.changeLocationByLocation,
      icon: Icons.sync,
      section: AppMenuSection.assets,
      route: AppRoutes.changeLocationByLocation,
    ),
    AppMenuItem(
      permissionLabel: 'Change Location By Asset',
      title: AppStrings.changeLocationByAsset,
      icon: Icons.sync_problem,
      section: AppMenuSection.assets,
      route: AppRoutes.changeLocationByAsset,
    ),
    AppMenuItem(
      permissionLabel: AppPermission.transitAssetsLabel,
      title: AppStrings.transit,
      icon: Icons.outbound,
      section: AppMenuSection.assets,
      route: AppRoutes.transitAssetSelection,
    ),
    AppMenuItem(
      permissionLabel: 'Identify Asset',
      title: AppStrings.identifyAsset,
      icon: Icons.search,
      section: AppMenuSection.assets,
      route: AppRoutes.identifyAsset,
    ),
    AppMenuItem(
      permissionLabel: 'Search Asset',
      title: AppStrings.searchAsset,
      icon: Icons.add_location,
      section: AppMenuSection.assets,
      route: AppRoutes.searchAsset,
    ),
    AppMenuItem(
      permissionLabel: 'Audit Assets',
      title: AppStrings.auditAssets,
      icon: Icons.library_books,
      section: AppMenuSection.assets,
      route: AppRoutes.auditAssets,
    ),
    AppMenuItem(
      permissionLabel: 'Link Equipment Tag',
      title: AppStrings.linkEquipmentTag,
      icon: Icons.link,
      section: AppMenuSection.equipments,
      route: AppRoutes.linkEquipmentTag,
    ),
    AppMenuItem(
      permissionLabel: 'Delink Equipment Tag',
      title: AppStrings.delinkEquipmentTag,
      icon: Icons.link_off,
      section: AppMenuSection.equipments,
      route: AppRoutes.delinkEquipmentTag,
    ),
    AppMenuItem(
      permissionLabel: 'Identify Equipment',
      title: AppStrings.identifyEquipment,
      icon: Icons.badge,
      section: AppMenuSection.equipments,
      route: AppRoutes.identifyEquipment,
    ),
    AppMenuItem(
      permissionLabel: 'Search Equipment',
      title: AppStrings.searchEquipment,
      icon: Icons.find_in_page,
      section: AppMenuSection.equipments,
      route: AppRoutes.searchEquipmentFind,
    ),
    AppMenuItem(
      permissionLabel: 'Material Tagging',
      title: AppStrings.materialAssignTag,
      icon: Icons.qr_code_scanner,
      section: AppMenuSection.materials,
      route: AppRoutes.assignMaterialTag,
    ),
    AppMenuItem(
      permissionLabel: 'Material Delink',
      title: AppStrings.materialUnassignTag,
      icon: Icons.qr_code_2,
      section: AppMenuSection.materials,
      route: AppRoutes.unassignMaterialTag,
    ),
    AppMenuItem(
      permissionLabel: 'Material Location Assign',
      title: AppStrings.materialAssignLocationTag,
      icon: Icons.map,
      section: AppMenuSection.materials,
      route: AppRoutes.assignMaterialLocationTag,
    ),
    AppMenuItem(
      permissionLabel: 'Material Location Change',
      title: AppStrings.changeLocationByMaterial,
      icon: Icons.sync_problem,
      section: AppMenuSection.materials,
      route: AppRoutes.changeLocationByMaterial,
    ),
    AppMenuItem(
      permissionLabel: AppPermission.transitAssetsLabel,
      title: AppStrings.transit,
      icon: Icons.outbound,
      section: AppMenuSection.materials,
      route: AppRoutes.transitAssetSelection,
    ),
    AppMenuItem(
      permissionLabel: 'Identify Material',
      title: AppStrings.identifyMaterial,
      icon: Icons.search,
      section: AppMenuSection.materials,
      route: AppRoutes.identifyMaterial,
    ),
    AppMenuItem(
      permissionLabel: 'Material Search',
      title: AppStrings.searchMaterial,
      icon: Icons.add_location,
      section: AppMenuSection.materials,
      route: AppRoutes.searchMaterial,
    ),
    AppMenuItem(
      permissionLabel: 'Material Issue',
      title: AppStrings.materialIssueNote,
      icon: Icons.assignment_outlined,
      section: AppMenuSection.materials,
      route: AppRoutes.materialIssueNote,
    ),
  ];

  static List<AppMenuItem> visibleItems(
    Set<String> permissionLabels, {
    AppMenuSection? section,
    bool drawerOnly = false,
    bool homeOnly = false,
  }) {
    return items.where((item) {
      if (section != null && item.section != section) return false;
      if (drawerOnly && !item.showInDrawer) return false;
      if (homeOnly && !item.showOnHome) return false;
      return permissionLabels.contains(_normalize(item.permissionLabel));
    }).toList();
  }

  static String _normalize(String value) => AppPermission.keyFor(value);
}
