import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../core/base/navigation_service.dart';
import '../../app_manager/user_data.dart';
import 'networkException/exception.dart';
import 'package:http/http.dart' as http;

class ApiClient extends GetConnect
    with NavigationService
    implements GetxService {
  late String? token;
  final String? appBaseUrl;

  // Response<dynamic> ?response;
  late Map<String, String> _mainHeader;

  ApiClient({required this.appBaseUrl}) {
    baseUrl = appBaseUrl;
    timeout = const Duration(seconds: 30);
    token = UserData().getLoginData.accessToken;
    _mainHeader = {'Authorization': "Bearer $token"};
    // _mainHeader =  {
    //   'Content-Type': 'application/json',
    // };
  }
  @override
  void onInit() {
    token = UserData().getLoginData.accessToken;
    _mainHeader = {'Authorization': "Bearer $token"};
    if (kDebugMode) {
      print('User token:> $token');
    }
    super.onInit();
  }

  /// get request
  Future<dynamic> getApi(String uri, {Map<String, dynamic>? query}) async {
    token = UserData().getLoginData.accessToken?.trim();
    _mainHeader = {'Authorization': "Bearer $token"};

    try {
      final response = await get(
        uri,
        query: query,
        headers: _mainHeader,
        contentType: 'application/json',
      );

      if (kDebugMode) {
        print('Urlll: ${response.request?.url}');
        print('body: $query');
        print('responsebody: ${response.body}');
        print('responsebody: ${response.statusCode}');

        print('User token:> $token');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw returnException(response);
      }
    } on SocketException catch (e) {
      throw FetchDataException("No Internet Connection");
    } on FormatException {
      throw FetchDataException("Bad response format");
    } on TimeoutException catch (e) {
      throw TimeoutException("Request timeout ${e.message}");
    } catch (e) {
      rethrow;
    }
  }

  /// Multipart form data POST API
  Future<http.Response> postDataByFormData({
    required String uri,
    required Map<String, String> fields,
    required Map<String, File?> files,
    Map<String, dynamic>? query,
  }) async {
    token = UserData().getLoginData.accessToken?.trim();

    try {
      http.MultipartRequest request;

      // Add query parameters if provided
      if (query != null) {
        final uriWithQuery = Uri.parse(baseUrl! + uri).replace(
          queryParameters: query.map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        );
        request = http.MultipartRequest("POST", uriWithQuery);
      } else {
        request = http.MultipartRequest("POST", Uri.parse(baseUrl! + uri));
      }

      // Add headers
      request.headers['Authorization'] = "Bearer $token";

      // Add text fields
      request.fields.addAll(fields);

      // Add files (if not null)
      for (var entry in files.entries) {
        if (entry.value != null) {
          final file = entry.value!;
          request.files.add(
            await http.MultipartFile.fromPath(
              entry.key,
              file.path,
              filename: file.path.split('/').last,
            ),
          );
        }
      }

      if (kDebugMode) {
        print('Url: ${baseUrl! + uri}');
        print('Fields: $fields');
        print(
          'Files: ${files.keys.where((key) => files[key] != null).toList()}',
        );
        print('User token: $token');
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw returnException(response as Response<dynamic>);
      }
    } on SocketException catch (e) {
      throw FetchDataException("No Internet Connection");
    } on FormatException {
      throw FetchDataException("Bad response format");
    } on TimeoutException catch (e) {
      throw TimeoutException("Request timeout ${e.message}");
    } catch (e) {
      if (kDebugMode) {
        print('Error in postDataByFormData: $e');
      }
      rethrow;
    }
  }

  /// post request
  Future<dynamic> postApi(uri, body, {bool fromLogin = false}) async {
    token = UserData().getLoginData.accessToken.toString();
    Map<String, String> _mainHeader = {
      'Authorization': "Bearer $token",
      'Content-Type': 'application/json',
      'accept': '*/*'
    };
    try {
      Response response = await post(
        uri, 
        body, 
        headers: _mainHeader,
        contentType: 'application/json',
      );

      if (kDebugMode) {
        print('Url:${baseUrl.toString() + uri}');
        print('body:$body');
        print('responsebody:${response.body}');
        print('statusCode:${response.statusCode}');
        print('User token:> $token');
      }
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw returnException(response);
      }
    } on SocketException catch (e) {
      throw FetchDataException("No Internet Connection");
    } on FormatException {
      throw FetchDataException("Bad response format");
    } on TimeoutException catch (e) {
      throw TimeoutException("Request timeout ${e.message}");
    } catch (e) {
      rethrow;
    }
  }

  /// delete api request
  Future<dynamic> deleteRequest(uri, query) async {
    token = UserData().getLoginData.accessToken.toString();
    Map<String, String> _mainHeader = {'Authorization': "Bearer $token"};
    try {
      Response response = await delete(
        uri,
        query: query,
        headers: _mainHeader,
        contentType: "application/json",
      );

      if (kDebugMode) {
        print('responsebody:${response.request!.url}');
        print('body:$query');
        print('responsebody:${response.body}');
        print('User token:> $token');
      }
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw returnException(response);
      }
    } on SocketException catch (e) {
      throw FetchDataException("No Internet Connection");
    } on FormatException {
      throw FetchDataException("Bad response format");
    } on TimeoutException catch (e) {
      throw TimeoutException("Request timeout ${e.message}");
    } catch (e) {
      rethrow;
    }
  }

  /// put api request
  Future<dynamic> putApi(uri, body, {Map<String, dynamic>? query}) async {
    token = UserData().getLoginData.accessToken.toString();
    Map<String, String> _mainHeader = {
      'Authorization': "Bearer $token",
      'Content-Type': 'application/json',
      'accept': '*/*'
    };
    try {
      print('body:$body');
      Response response = await put(
        uri,
        body,

        // headers: _mainHeader,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        query: query,
        // contentType: "application/json"
      );
      if (kDebugMode) {
        print('Url:${response.request!.url}');
        print('body:$body');
        print('responsebody:${response.body}');
        print('User token:> $token');
      }
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response;
      } else {
        throw returnException(response);
      }
    } on SocketException catch (e) {
      throw FetchDataException("No Internet Connection");
    } on FormatException {
      throw FetchDataException("Bad response format");
    } on TimeoutException catch (e) {
      throw TimeoutException("Request timeout ${e.message}");
    } catch (e) {
      rethrow;
    }
  }

  // Future<http.Response> putMultipartApi({
  //   required String url,
  //   required Map<String, String> fields,
  //   required Map<String, File?> files,
  // }) async {
  //   final uri = Uri.parse(baseUrl! + url);
  //   final token = UserData().getLoginData.token.toString();
  //
  //   final request = http.MultipartRequest("PUT", uri);
  //   request.headers['Authorization'] = "Bearer $token";
  //
  //   // Add text fields
  //   request.fields.addAll(fields);
  //
  //   // Add files (if not null)
  //   for (var entry in files.entries) {
  //     if (entry.value != null) {
  //       final file = entry.value!;
  //       request.files.add(await http.MultipartFile.fromPath(
  //         entry.key,
  //         file.path,
  //         filename: file.path.split('/').last,
  //       ));
  //     }
  //   }
  //
  //   final streamedResponse = await request.send();
  //   final response = await http.Response.fromStream(streamedResponse);
  //
  //   return response;
  // }

  Future<http.Response> putMultipartApi({
    required String url,
    required Map<String, String> fields,
    required Map<String, dynamic> files, // dynamic: can be File or List<File>
  }) async {
    final uri = Uri.parse(baseUrl! + url);
    final token = UserData().getLoginData.accessToken.toString();

    final request = http.MultipartRequest("PUT", uri);
    request.headers['Authorization'] = "Bearer $token";

    // Add text fields
    request.fields.addAll(fields);

    // Handle both File and List<File>
    for (var entry in files.entries) {
      var value = entry.value;

      if (value is File) {
        // Single file
        request.files.add(
          await http.MultipartFile.fromPath(
            entry.key,
            value.path,
            filename: value.path.split('/').last,
          ),
        );
      } else if (value is List<File>) {
        for (var file in value) {
          request.files.add(
            await http.MultipartFile.fromPath(
              entry.key,
              file.path,
              filename: file.path.split('/').last,
            ),
          );
        }
      }
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    return response;
  }
}
