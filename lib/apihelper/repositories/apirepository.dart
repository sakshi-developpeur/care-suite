import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../api_provider/api_provider.dart';

class ApiRepository {
  ApiClient apiClient;

  ApiRepository({required this.apiClient});

  Future<Response> getApi(getApiEndPoint, {query}) async {
    return await apiClient.getApi(getApiEndPoint, query: query);
  }

  Future<Response> postApi(endPoint, body, {bool isFromLogin = false}) async {
    return await apiClient.postApi(endPoint, body, fromLogin: isFromLogin);
  }

  Future<Response> deleteReq(endPoint, {dynamic query}) async {
    return await apiClient.deleteRequest(endPoint, query);
  }

  Future<Response> putApiCall(endPoint, body, {query}) async {
    return await apiClient.putApi(endPoint, body, query: query);
  }

  Future<http.Response> multiPartApiCall(
    endPoint,
    body,
    dynamic files, {
    query,
  }) async {
    return await apiClient.postDataByFormData(
      uri: endPoint,
      fields: body,
      files: files,
      query: query,
    );
  }

  Future<http.Response> putMultipartApi(
    endPoint,
    body,
    dynamic files, {
    query,
  }) async {
    return await apiClient.putMultipartApi(
      url: endPoint,
      fields: body,
      files: files,
    );
  }

  Future<http.Response> postDataByFormData({
    required String uri,
    required Map<String, String> fields,
    required Map<String, File?> files,
    Map<String, dynamic>? query,
  }) async {
    return await apiClient.postDataByFormData(
      uri: uri,
      fields: fields,
      files: files,
      query: query,
    );
  }
}
