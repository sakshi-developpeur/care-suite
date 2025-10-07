import 'dart:convert';

import 'package:get/get_connect.dart';

dynamic returnException(Response response) {
  dynamic message = 'Error occurred while communicating with server';

  try {
    if (response.body == null) {
      message = 'Server did not respond';
    } else if (response.body is String) {
      final decodedBody = json.decode(response.body);
      message = decodedBody['message'] ?? message;
    } else if (response.body is Map) {
      message = response.body['message'] ?? message;
    }
  } catch (e) {
    message =
        response.body['data'] ??
        'Error occurred while communicating with server';
  }

  switch (response.statusCode) {
    case 400:
      return BadRequestException(message);
    case 401:
    case 403:
    case 404:
      return UnauthorisedException(message);
    case 500:
      return FetchDataException(
        'Error occurred while communicating with server',
      );
    default:
      return FetchDataException(
        'Error occurred while communicating with server',
      );
  }
}

class NetworkException implements Exception {
  final dynamic _message;
  final dynamic _prefix;

  NetworkException([this._message, this._prefix]);

  @override
  String toString() {
    return "$_prefix $_message";
  }
}

class FetchDataException extends NetworkException {
  FetchDataException([String? message])
    : super(message, "Error During Communication: ");
}

class BadRequestException extends NetworkException {
  BadRequestException([message]) : super(message, "No Data: ");
}

class UnauthorisedException extends NetworkException {
  UnauthorisedException([message]) : super(message, "No Data: ");
}
