import 'package:midas/Material/Models/material_tagging_detail_model.dart';

enum TransitType {
  withinOrganization(1, 'Within-Organization'),
  withinOrganizationGroup(2, 'Within-OrganizationGroup'),
  outsideOrganization(3, 'Outside-Organization');

  const TransitType(this.id, this.label);

  final int id;
  final String label;

  static TransitType fromId(int? id) {
    return TransitType.values.firstWhere(
      (type) => type.id == id,
      orElse: () => TransitType.withinOrganization,
    );
  }
}

/// Outside categories stored as a string. The API has no lookup endpoint;
/// these are the categories accepted by CreateTransit.
const transitOutsideTypes = <String>[
  'Vendor',
  'Customer',
  'Employee',
  'Other',
];

const transitStatusOptions = <String>[
  'In Transit',
  'Completed',
  'Received',
];

const otherPurposeId = -1;

class TransitFormArguments {
  const TransitFormArguments({required this.assets});

  final List<TransitAssetModel> assets;

  factory TransitFormArguments.fromMaterials(
    List<MaterialTaggingDetailModel> materials,
  ) {
    return TransitFormArguments(
      assets: [
        for (final material in materials)
          TransitAssetModel(
            assetName: material.materialName,
            assetCode: material.materialCode,
            tagCode: material.tagCode,
            locationCode: material.location ?? '',
          ),
      ],
    );
  }
}

class TransitAssetModel {
  const TransitAssetModel({
    this.assetId,
    required this.assetName,
    required this.assetCode,
    this.serialNo = '',
    required this.tagCode,
    this.locationCode = '',
    this.organizationId,
    this.organizationName = '',
    this.sectionId,
    this.sectionName = '',
  });

  final int? assetId;
  final String assetName;
  final String assetCode;
  final String serialNo;
  final String tagCode;
  final String locationCode;
  final int? organizationId;
  final String organizationName;
  final int? sectionId;
  final String sectionName;

  String get displayLabel {
    final name = assetName.trim();
    final code = assetCode.trim();
    if (name.isEmpty) return code.isEmpty ? tagCode : code;
    if (code.isEmpty) return name;
    return '$name ($code)';
  }

  TransitAssetModel copyWith({
    int? assetId,
    String? assetName,
    String? assetCode,
    String? serialNo,
    String? tagCode,
    String? locationCode,
    int? organizationId,
    String? organizationName,
    int? sectionId,
    String? sectionName,
  }) {
    return TransitAssetModel(
      assetId: assetId ?? this.assetId,
      assetName: assetName ?? this.assetName,
      assetCode: assetCode ?? this.assetCode,
      serialNo: serialNo ?? this.serialNo,
      tagCode: tagCode ?? this.tagCode,
      locationCode: locationCode ?? this.locationCode,
      organizationId: organizationId ?? this.organizationId,
      organizationName: organizationName ?? this.organizationName,
      sectionId: sectionId ?? this.sectionId,
      sectionName: sectionName ?? this.sectionName,
    );
  }

  factory TransitAssetModel.fromJson(Map<String, dynamic> json) {
    return TransitAssetModel(
      assetId: _toInt(json['assetId'] ?? json['AssetId']),
      assetName: _str(json['assetName'] ?? json['AssetName']),
      assetCode: _str(json['assetCode'] ?? json['AssetCode']),
      serialNo: _str(json['serialNo'] ?? json['SerialNo']),
      tagCode: _str(json['tagCode'] ?? json['TagCode'] ?? json['tagCodes']),
      locationCode: _str(json['locationCode'] ?? json['LocationCode']),
      organizationId: _toInt(
        json['organizationId'] ?? json['OrganizationId'] ?? json['orgId'],
      ),
      organizationName: _str(
        json['organizationName'] ?? json['OrganizationName'],
      ),
      sectionId: _toInt(json['sectionId'] ?? json['SectionId']),
      sectionName: _str(json['sectionName'] ?? json['SectionName']),
    );
  }

  static List<TransitAssetModel> listFromResponse(dynamic response) {
    return _mapsFrom(response, const ['assets', 'asset'])
        .map(TransitAssetModel.fromJson)
        .toList();
  }
}

class TransitOrganizationModel {
  const TransitOrganizationModel({
    required this.id,
    required this.name,
    this.orgGroupId,
  });

  final int id;
  final String name;
  final int? orgGroupId;

  factory TransitOrganizationModel.fromJson(Map<String, dynamic> json) {
    return TransitOrganizationModel(
      id: _toInt(json['id'] ?? json['Id']) ?? 0,
      name: _str(json['name'] ?? json['Name'] ?? json['value'] ?? json['Value']),
      orgGroupId: _toInt(json['orgGroupId'] ?? json['OrgGroupId']),
    );
  }

  static List<TransitOrganizationModel> listFromResponse(dynamic response) {
    return _mapsFrom(response, const ['organization', 'organizations'])
        .map(TransitOrganizationModel.fromJson)
        .where((item) => item.id > 0 && item.name.isNotEmpty)
        .toList();
  }
}

class TransitSectionModel {
  const TransitSectionModel({
    required this.id,
    required this.name,
    this.organizationId,
  });

  final int id;
  final String name;
  final int? organizationId;

  factory TransitSectionModel.fromJson(Map<String, dynamic> json) {
    return TransitSectionModel(
      id: _toInt(json['id'] ?? json['Id']) ?? 0,
      name: _str(json['name'] ?? json['Name']),
      organizationId: _toInt(
        json['organizationId'] ??
            json['OrganizationId'] ??
            json['orgId'] ??
            json['OrgId'],
      ),
    );
  }

  static List<TransitSectionModel> listFromResponse(dynamic response) {
    return _mapsFrom(response, const ['section', 'sections'])
        .map(TransitSectionModel.fromJson)
        .where((item) => item.id > 0 && item.name.isNotEmpty)
        .toList();
  }
}

class TransitEmployeeModel {
  const TransitEmployeeModel({
    required this.id,
    required this.name,
    this.orgId,
    this.orgName = '',
    this.employeeCode = '',
    this.mobileNo = '',
  });

  final int id;
  final String name;
  final int? orgId;
  final String orgName;
  final String employeeCode;
  final String mobileNo;

  String get menuLabel {
    if (employeeCode.isEmpty) return name;
    return '$name ($employeeCode)';
  }

  factory TransitEmployeeModel.fromJson(Map<String, dynamic> json) {
    return TransitEmployeeModel(
      id: _toInt(json['id'] ?? json['Id']) ?? 0,
      name: _str(json['name'] ?? json['Name']),
      orgId: _toInt(json['orgId'] ?? json['OrgId']),
      orgName: _str(json['orgName'] ?? json['OrgName']),
      employeeCode: _str(json['employeeCode'] ?? json['EmployeeCode']),
      mobileNo: _str(json['mobileNo'] ?? json['MobileNo'] ?? json['contactNumber']),
    );
  }

  static List<TransitEmployeeModel> listFromResponse(dynamic response) {
    return _mapsFrom(response, const ['employees', 'employee'])
        .map(TransitEmployeeModel.fromJson)
        .where((item) => item.id > 0 && item.name.isNotEmpty)
        .toList();
  }
}

class TransitPurposeModel {
  const TransitPurposeModel({required this.id, required this.name});

  final int id;
  final String name;

  bool get isOther => id == otherPurposeId;

  factory TransitPurposeModel.fromJson(Map<String, dynamic> json) {
    return TransitPurposeModel(
      id: _toInt(json['id'] ?? json['Id']) ?? 0,
      name: _str(json['name'] ?? json['Name']),
    );
  }

  static List<TransitPurposeModel> listFromResponse(dynamic response) {
    final items = _mapsFrom(response, const ['remarks', 'remark'])
        .map(TransitPurposeModel.fromJson)
        .where((item) => item.id > 0 && item.name.isNotEmpty)
        .toList();
    items.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    return items;
  }
}

class LatestTransitedAssetModel {
  const LatestTransitedAssetModel({
    this.transitDetailId,
    this.assetName = '',
    this.tagCode = '',
    this.serialNo = '',
    this.transitStatus = '',
    this.fromOrganization = '',
    this.fromSection = '',
    this.toOrganization = '',
    this.toSection = '',
    this.outsideOrganizationName = '',
    this.contactName = '',
    this.contactNumber = '',
    this.remark = '',
    this.isReturnable = false,
    this.returnDate,
    this.transitDate,
  });

  final int? transitDetailId;
  final String assetName;
  final String tagCode;
  final String serialNo;
  final String transitStatus;
  final String fromOrganization;
  final String fromSection;
  final String toOrganization;
  final String toSection;
  final String outsideOrganizationName;
  final String contactName;
  final String contactNumber;
  final String remark;
  final bool isReturnable;
  final DateTime? returnDate;
  final DateTime? transitDate;

  factory LatestTransitedAssetModel.fromJson(Map<String, dynamic> json) {
    return LatestTransitedAssetModel(
      transitDetailId: _toInt(json['transitDetailId'] ?? json['TransitDetailId']),
      assetName: _str(json['assetName'] ?? json['AssetName']),
      tagCode: _str(json['tagCode'] ?? json['TagCode']),
      serialNo: _str(json['serialNo'] ?? json['SerialNo']),
      transitStatus: _str(json['transitStatus'] ?? json['TransitStatus']),
      fromOrganization: _str(json['fromOrganization'] ?? json['FromOrganization']),
      fromSection: _str(json['fromSection'] ?? json['FromSection']),
      toOrganization: _str(json['toOrganization'] ?? json['ToOrganization']),
      toSection: _str(json['toSection'] ?? json['ToSection']),
      outsideOrganizationName: _str(
        json['outsideOrganizationName'] ?? json['OutsideOrganizationName'],
      ),
      contactName: _str(json['contactName'] ?? json['ContactName']),
      contactNumber: _str(json['contactNumber'] ?? json['ContactNumber']),
      remark: _str(json['remark'] ?? json['Remark']),
      isReturnable: json['isReturnable'] == true || json['IsReturnable'] == true,
      returnDate: _toDate(json['returnDate'] ?? json['ReturnDate']),
      transitDate: _toDate(json['transitDate'] ?? json['TransitDate']),
    );
  }

  static List<LatestTransitedAssetModel> listFromResponse(dynamic response) {
    return _mapsFrom(
      response,
      const ['latestTransitedAssets', 'latestTransitedAsset'],
    ).map(LatestTransitedAssetModel.fromJson).toList();
  }
}

class TransitReportRowModel {
  const TransitReportRowModel({required this.values});

  final Map<String, String> values;

  String get assetName => _first(['assetName', 'AssetName', 'materialName']);
  String get tagCode => _first(['tagCode', 'TagCode']);
  String get serialNo => _first(['serialNo', 'SerialNo']);
  String get locationCode => _first(['locationCode', 'LocationCode']);
  String get status => _first(['transitStatus', 'status', 'Status']);

  String _first(List<String> keys) {
    for (final key in keys) {
      final value = values[key];
      if (value != null && value.isNotEmpty) return value;
    }
    return '';
  }

  factory TransitReportRowModel.fromJson(Map<String, dynamic> json) {
    final values = <String, String>{};
    json.forEach((key, value) {
      if (value == null) return;
      if (value is Map || value is List) return;
      final text = value.toString().trim();
      if (text.isEmpty || text == 'null') return;
      values[key] = text;
    });
    return TransitReportRowModel(values: values);
  }

  static List<TransitReportRowModel> listFromResponse(dynamic response) {
    return _mapsFrom(
      response,
      const [
        'transitListAssetStockInDetail',
        'transitListAssetStockInDetails',
        'assetStockIn',
      ],
    ).map(TransitReportRowModel.fromJson).where((row) => row.values.isNotEmpty).toList();
  }
}

class CreateTransitRequest {
  const CreateTransitRequest({
    required this.tagCodes,
    required this.fromOrganizationId,
    required this.fromSectionId,
    required this.isReturnable,
    this.toOrganizationId,
    this.toSectionId,
    this.outsideOrganizationName,
    this.outsideType,
    this.contactPersonId,
    this.contactName,
    this.contactNumber,
    this.remarksId,
    this.customRemark,
    this.status,
    this.returnDate,
  });

  final List<String> tagCodes;
  final int? fromOrganizationId;
  final int? fromSectionId;
  final int? toOrganizationId;
  final int? toSectionId;
  final String? outsideOrganizationName;
  final String? outsideType;
  final int? contactPersonId;
  final String? contactName;
  final String? contactNumber;
  final int? remarksId;
  final String? customRemark;
  final bool isReturnable;
  final String? status;
  final String? returnDate;

  Map<String, dynamic> toJson() => {
        'tagCodes': tagCodes,
        'fromOrganizationId': fromOrganizationId,
        'fromSectionId': fromSectionId,
        'toOrganizationId': toOrganizationId,
        'toSectionId': toSectionId,
        'outsideOrganizationName': outsideOrganizationName,
        'outsideType': outsideType,
        'contactPersonId': contactPersonId,
        'contactName': contactName,
        'contactNumber': contactNumber,
        'remarksId': remarksId,
        'customRemark': customRemark,
        'isReturnable': isReturnable,
        'status': status,
        'returnDate': returnDate,
      };
}

List<Map<String, dynamic>> _mapsFrom(dynamic response, List<String> keys) {
  final node = _dataNode(response);
  if (node is List) return _mapList(node);
  if (node is Map) {
    for (final key in keys) {
      final value = node[key] ?? node[_pascal(key)];
      if (value is List) return _mapList(value);
    }
    for (final value in node.values) {
      if (value is List) return _mapList(value);
    }
  }
  return const [];
}

dynamic _dataNode(dynamic response) {
  if (response is Map) {
    final nested = response['response'] ?? response['Response'];
    if (nested is Map) return _dataNode(nested);
    if (response.containsKey('data') || response.containsKey('Data')) {
      return response['data'] ?? response['Data'];
    }
  }
  return response;
}

List<Map<String, dynamic>> _mapList(List<dynamic> items) {
  return items
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}

String _pascal(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1);
}

String _str(dynamic value) => (value ?? '').toString().trim();

int? _toInt(dynamic value) {
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value.trim());
  return null;
}

DateTime? _toDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  final parsed = DateTime.tryParse(value.toString());
  return parsed;
}
