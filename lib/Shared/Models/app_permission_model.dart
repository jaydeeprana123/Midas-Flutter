import 'dart:convert';

AppPermission appPermissionFromJson(String str) =>
    AppPermission.fromJson(json.decode(str));

String appPermissionToJson(AppPermission data) => json.encode(data.toJson());

class AppPermission {
  static const transitAssetsLabel = 'Transit Assets';

  const AppPermission({
    required this.label,
    this.module,
    this.isDeleted = false,
  });

  final String label;
  final int? module;
  final bool isDeleted;

  bool get isActive => label.isNotEmpty && !isDeleted;

  /// Collapses normal and non-breaking spaces so "Transit Assets" matches the API label.
  static String normalizeLabel(String value) {
    return value
        .replaceAll(RegExp(r'[\u00A0\u1680\u2000-\u200A\u202F\u205F\u3000\uFEFF]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  static String keyFor(String value) => normalizeLabel(value).toLowerCase();

  bool matches(String expected) => keyFor(label) == keyFor(expected);

  factory AppPermission.fromJson(Map<String, dynamic> json) {
    return AppPermission(
      label: normalizeLabel(
        (json['label'] ?? json['Label'] ?? '').toString(),
      ),
      module: _readInt(json['module'] ?? json['Module']),
      isDeleted: json['isDeleted'] == true || json['IsDeleted'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
        'label': label,
        'module': module,
        'isDeleted': isDeleted,
      };

  static int? _readInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
