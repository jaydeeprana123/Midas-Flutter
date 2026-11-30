import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:midas/Location/Models/transit_models.dart';
import 'package:midas/Location/location_repository.dart';
import 'package:midas/Shared/Services/secure_storage_service.dart';
import 'package:midas/Shared/Widgets/app_message_dialog.dart';
import 'package:midas/app/constants/app_strings.dart';

class TransitAssetSearchController extends GetxController {
  TransitAssetSearchController({
    required this.locationRepository,
    required this.secureStorage,
  });

  final LocationRepository locationRepository;
  final SecureStorageService secureStorage;

  final searchController = TextEditingController();
  final results = <TransitAssetModel>[].obs;
  final isLoading = false.obs;
  final hasQuery = false.obs;

  Timer? _debounce;
  int _requestToken = 0;
  int _orgId = 0;

  @override
  void onInit() {
    super.onInit();
    _search('');
  }

  void onQueryChanged(String value) {
    final query = value.trim();
    hasQuery.value = query.isNotEmpty;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      _search(query);
    });
  }

  Future<void> _search(String query) async {
    final token = ++_requestToken;
    isLoading.value = true;
    try {
      _orgId = _orgId > 0 ? _orgId : (await secureStorage.orgId ?? 0);
      if (token != _requestToken) return;
      if (_orgId <= 0) {
        results.clear();
        return;
      }
      final assets = await locationRepository.searchAssets(
        keyword: query,
        orgId: _orgId,
      );
      if (token != _requestToken) return;
      results.assignAll(assets);
    } on DioException catch (error) {
      if (token != _requestToken) return;
      results.clear();
      if (!_isNotFound(error) && query.isNotEmpty) {
        await showAppMessageDialog(
          _message(error, AppStrings.unableToSearchAssetsRetry),
        );
      }
    } catch (_) {
      if (token != _requestToken) return;
      results.clear();
      if (query.isNotEmpty) {
        await showAppMessageDialog(AppStrings.unableToSearchAssetsRetry);
      }
    } finally {
      if (token == _requestToken) isLoading.value = false;
    }
  }

  void selectAsset(TransitAssetModel asset) {
    Get.back(result: asset);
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

  @override
  void onClose() {
    _debounce?.cancel();
    searchController.dispose();
    super.onClose();
  }
}
