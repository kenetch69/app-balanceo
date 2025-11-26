import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../core/config/app_config.dart';
import '../../core/utils/secure_logger.dart';
import '../../core/error_handling/app_exceptions.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  String? _token;
  
  void setToken(String token) {
    _token = token;
    SecureLogger.info('Authentication token updated');
  }
  
  void clearToken() {
    _token = null;
    SecureLogger.info('Authentication token cleared');
  }

  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    
    return headers;
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    return _makeRequest(() => http.get(
      Uri.parse('${AppConfig.apiBaseUrl}$endpoint'),
      headers: _headers,
    ));
  }

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data) async {
    return _makeRequest(() => http.post(
      Uri.parse('${AppConfig.apiBaseUrl}$endpoint'),
      headers: _headers,
      body: jsonEncode(data),
    ));
  }

  Future<Map<String, dynamic>> put(String endpoint, Map<String, dynamic> data) async {
    return _makeRequest(() => http.put(
      Uri.parse('${AppConfig.apiBaseUrl}$endpoint'),
      headers: _headers,
      body: jsonEncode(data),
    ));
  }

  Future<Map<String, dynamic>> delete(String endpoint) async {
    return _makeRequest(() => http.delete(
      Uri.parse('${AppConfig.apiBaseUrl}$endpoint'),
      headers: _headers,
    ));
  }

  Future<Map<String, dynamic>> _makeRequest(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(AppConfig.requestTimeout);
      
      SecureLogger.info(
        'API Response: ${response.statusCode}',
        metadata: {
          'status_code': response.statusCode,
          'response_length': response.body.length,
        },
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (response.body.isEmpty) {
          return {};
        }
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw HttpException('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      SecureLogger.error(
        'API request failed',
        error: e,
        metadata: {'error_type': e.runtimeType.toString()},
      );
      rethrow;
    }
  }
}