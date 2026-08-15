import 'package:dio/dio.dart';
// import 'package:mobile_assignment/core/enums/api_endpoints.dart';
import 'package:mobile_assignment/core/networks/api_clients.dart';

class ApiService {
  final ApiClient _apiClient;

  ApiService(this._apiClient);

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) {
    return _apiClient.dio.get(path, queryParameters: queryParameters);
  }
}
