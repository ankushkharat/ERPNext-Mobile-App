import 'package:dio/dio.dart';

import '../config/app_config.dart';

class FrappeApiService {
  FrappeApiService({required AppConfig config})
      : _dio = Dio(
          BaseOptions(
            baseUrl: config.baseUrl,
            headers: {
              'Authorization': 'token ${config.token}',
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        );

  final Dio _dio;

  Future<Map<String, dynamic>> getDocTypeMetadata(String docType) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/method/frappe.desk.form.load.getdoc',
      queryParameters: {
        'doctype': 'DocType',
        'name': docType,
      },
    );

    return response.data?['message'] as Map<String, dynamic>? ?? {};
  }

  Future<List<dynamic>> getList({
    required String doctype,
    List<String> fields = const ['name'],
    int limit = 20,
    int start = 0,
    Map<String, dynamic>? filters,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/resource/$doctype',
      queryParameters: {
        'fields': fields,
        'limit_page_length': limit,
        'limit_start': start,
        if (filters != null) 'filters': filters,
      },
    );

    return response.data?['data'] as List<dynamic>? ?? [];
  }

  Future<Map<String, dynamic>> getDoc({
    required String doctype,
    required String name,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/resource/$doctype/$name',
    );

    return response.data?['data'] as Map<String, dynamic>? ?? {};
  }

  Future<Map<String, dynamic>> createDoc({
    required String doctype,
    required Map<String, dynamic> payload,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/resource/$doctype',
      data: payload,
    );

    return response.data?['data'] as Map<String, dynamic>? ?? {};
  }

  Future<Map<String, dynamic>> updateDoc({
    required String doctype,
    required String name,
    required Map<String, dynamic> payload,
  }) async {
    final response = await _dio.put<Map<String, dynamic>>(
      '/api/resource/$doctype/$name',
      data: payload,
    );

    return response.data?['data'] as Map<String, dynamic>? ?? {};
  }

  Future<void> deleteDoc({
    required String doctype,
    required String name,
  }) async {
    await _dio.delete<void>('/api/resource/$doctype/$name');
  }
}
