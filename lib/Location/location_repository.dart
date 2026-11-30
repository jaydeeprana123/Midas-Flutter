import 'package:midas/AssetTag/Models/stock_in_response_model.dart';
import 'package:midas/Location/Models/add_asset_location_model.dart';
import 'package:midas/Location/Models/change_location_remark_model.dart';
import 'package:midas/Location/Models/location_asset_model.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Location/Models/update_asset_location_model.dart';
import 'package:midas/Shared/Services/api_client.dart';

class LocationRepository {
  LocationRepository(this._apiClient);

  final ApiClient _apiClient;

  /// Assigns a location to one or more asset tags.
  /// `POST /api/Location/InsertAssetLocation`
  Future<StockInResponseModel> insertAssetLocation(
    AddAssetLocationModel request,
  ) async {
    final json = await _apiClient.post(
      '/api/Location/InsertAssetLocation',
      body: request.toJson(),
    );
    return StockInResponseModel.fromJson(json);
  }

  /// Fetches assets assigned to a location code.
  /// `GET /api/Location/GetAssetDetailsByLocationCode/{LocationCode}`
  Future<LocationAssetsResult> getAssetDetailsByLocationCode(
    String locationCode,
  ) async {
    final json = await _apiClient.get(
      '/api/Location/GetAssetDetailsByLocationCode/${Uri.encodeComponent(locationCode)}',
    );
    return LocationAssetsResult.fromJson(json);
  }

  /// Fetches change-location remarks for shift or transit.
  /// `GET /api/ChangelocationRemarks/GetAllChangelocationRemark?IsTransit=`
  Future<List<ChangeLocationRemarkModel>> getChangeLocationRemarks({
    required bool isTransit,
  }) async {
    final json = await _apiClient.getWithQuery(
      '/api/ChangelocationRemarks/GetAllChangelocationRemark',
      queryParameters: {'IsTransit': isTransit},
    );
    return ChangeLocationRemarkModel.listFromResponse(json);
  }

  /// Updates asset locations to a new destination.
  /// `PUT /api/Location/UpdateAssetLocation`
  Future<StockInResponseModel> updateAssetLocation(
    UpdateAssetLocationModel request,
  ) async {
    final json = await _apiClient.putRaw(
      '/api/Location/UpdateAssetLocation',
      data: request.toJson(),
    );
    return StockInResponseModel.fromJson(json);
  }

  /// `GET /api/Location/SearchAssets?keyword=&orgId=`
  Future<List<TransitAssetModel>> searchAssets({
    required String keyword,
    required int orgId,
  }) async {
    final json = await _apiClient.getWithQuery(
      '/api/Location/SearchAssets',
      queryParameters: {
        'keyword': keyword,
        'orgId': orgId,
      },
    );
    return TransitAssetModel.listFromResponse(json);
  }

  /// `GET /api/Organization/GetAllOrganizations`
  Future<List<TransitOrganizationModel>> getOrganizations() async {
    final json = await _apiClient.get('/api/Organization/GetAllOrganizations');
    return TransitOrganizationModel.listFromResponse(json);
  }

  /// `GET /api/Organization/GetAllOrganizationsUnfiltered`
  Future<List<TransitOrganizationModel>> getOrganizationsUnfiltered() async {
    final json =
        await _apiClient.get('/api/Organization/GetAllOrganizationsUnfiltered');
    return TransitOrganizationModel.listFromResponse(json);
  }

  /// `GET /api/Section/GetAllSections`
  Future<List<TransitSectionModel>> getSections() async {
    final json = await _apiClient.get('/api/Section/GetAllSections');
    return TransitSectionModel.listFromResponse(json);
  }

  /// `GET /api/Employees/GetAllEmployees?flag=false&ignoreOrgFilter=true`
  Future<List<TransitEmployeeModel>> getTransitEmployees() async {
    final json = await _apiClient.getWithQuery(
      '/api/Employees/GetAllEmployees',
      queryParameters: const {
        'flag': false,
        'ignoreOrgFilter': true,
      },
    );
    return TransitEmployeeModel.listFromResponse(json);
  }

  /// `GET /api/ChangelocationRemarks/GetAllChangelocationRemark?IsTransit=true`
  Future<List<TransitPurposeModel>> getTransitPurposes() async {
    final json = await _apiClient.getWithQuery(
      '/api/ChangelocationRemarks/GetAllChangelocationRemark',
      queryParameters: const {'IsTransit': true},
    );
    return TransitPurposeModel.listFromResponse(json);
  }

  /// `POST /api/Location/CreateTransit`
  Future<StockInResponseModel> createTransit(CreateTransitRequest request) async {
    final json = await _apiClient.post(
      '/api/Location/CreateTransit',
      body: request.toJson(),
    );
    return StockInResponseModel.fromJson(json);
  }

  /// `PUT /api/Location/UpdateTransitStatus`
  Future<StockInResponseModel> updateTransitStatus({
    required int transitDetailId,
    required String status,
  }) async {
    final json = await _apiClient.putRaw(
      '/api/Location/UpdateTransitStatus',
      data: {
        'transitDetailId': transitDetailId,
        'status': status,
      },
    );
    return StockInResponseModel.fromJson(json);
  }

  /// `GET /api/Location/GetLatestTransitedAssets`
  Future<List<LatestTransitedAssetModel>> getLatestTransitedAssets() async {
    final json = await _apiClient.get('/api/Location/GetLatestTransitedAssets');
    return LatestTransitedAssetModel.listFromResponse(json);
  }

  /// `GET /api/AssetStockIn/GetAllTransitListAssetStockInDetailsReport?orgId=`
  Future<List<TransitReportRowModel>> getTransitStockInReport({
    required int orgId,
  }) async {
    final json = await _apiClient.getWithQuery(
      '/api/AssetStockIn/GetAllTransitListAssetStockInDetailsReport',
      queryParameters: {'orgId': orgId},
    );
    return TransitReportRowModel.listFromResponse(json);
  }
}

class LocationAssetsResult {
  const LocationAssetsResult({
    required this.succeeded,
    required this.message,
    required this.assets,
  });

  final bool succeeded;
  final String message;
  final List<LocationAssetModel> assets;

  factory LocationAssetsResult.fromJson(Map<String, dynamic> json) {
    final isSuccess = json['isSuccess'] == true || json['IsSuccess'] == true;
    final status = json['status'] ?? json['Status'];
    return LocationAssetsResult(
      succeeded: isSuccess || status == 200,
      message: (json['message'] ?? json['Message'] ?? '').toString(),
      assets: LocationAssetModel.listFromResponse(json),
    );
  }
}
