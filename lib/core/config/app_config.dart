class AppConfig {
  static const String appName = 'Flutter Template Base';
  static const String version = '1.0.0';
  
  // API Configuration
  static const String baseUrl = 'http://192.168.0.9:8080';
  static const String apiVersion = 'v1';
  static const Duration requestTimeout = Duration(seconds: 30);
  
  // Environment
  static const bool isProduction = bool.fromEnvironment('dart.vm.product');
  static const bool enableLogging = !isProduction;
  
  // URLs
  static String get apiBaseUrl => '$baseUrl/api/$apiVersion';
}