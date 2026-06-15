import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  final http.Client _client;
  static const Duration _timeoutDuration = Duration(seconds: 10);

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> get(String endpoint, {Map<String, String>? queryParams}) async {
    Uri uri = Uri.parse(endpoint);
    if (queryParams != null && queryParams.isNotEmpty) {
      uri = uri.replace(queryParameters: queryParams.map((key, val) => MapEntry(key, val)));
    }

    try {
      final response = await _client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(_timeoutDuration);

      return _processResponse(response);
    } on SocketException {
      throw const SocketException("Connection failed. Check your network or server status.");
    } on TimeoutException {
      throw TimeoutException("Connection timed out. The server is taking too long to respond.");
    } catch (e) {
      rethrow;
    }
  }

  Map<String, dynamic> _processResponse(http.Response response) {
    final int statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      try {
        return json.decode(response.body) as Map<String, dynamic>;
      } catch (_) {
        throw const FormatException("Invalid JSON format received from server.");
      }
    } else {
      String errorMessage = "Server returned status code $statusCode";
      try {
        final Map<String, dynamic> errorBody = json.decode(response.body);
        if (errorBody.containsKey('message')) {
          errorMessage = errorBody['message'];
        }
      } catch (_) {}
      throw HttpException(errorMessage);
    }
  }
}
