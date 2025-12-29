class ApiEndpoints {
  // Base URL - Replace with your actual API URL
  static const String baseUrl = 'https://api.example.com';

  // Connection Timeout
  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Auth Routes
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String userProfile = '/user/profile';

  // Add other endpoints here
}
