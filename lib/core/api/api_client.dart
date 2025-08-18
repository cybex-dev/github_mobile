import 'package:http/http.dart' as http;
import 'dart:convert';

import '../exceptions/exceptions.dart';

abstract class ApiClient {
  final String baseUrl;
  late Map<String, String> _defaultHeaders;

  ApiClient(this.baseUrl, {Map<String, String>? defaultHeaders}) : _defaultHeaders = defaultHeaders ?? {};

  setHeaders(Map<String, String> headers) {
    _defaultHeaders.clear();
    _defaultHeaders.addAll(headers);
  }

  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParams, Map<String, String>? headers}) async {
    final params = (queryParams ?? {}).map((key, value) => MapEntry(key, value.toString()));
    final uri = Uri.parse('$baseUrl$endpoint').replace(queryParameters: params);
    final mergedHeaders = {
      ..._defaultHeaders,
      ...?headers,
    };

    final response = await http.get(uri, headers: mergedHeaders);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw ServerException(message: 'Request to "$endpoint" failed. Code: ${response.statusCode}');
    }
  }
}
