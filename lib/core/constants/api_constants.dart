/// Centralised API constants.
/// Swap [baseUrl] to point to your live / staging server.
abstract final class ApiConstants {
  /// Base URL of the backend API.
  /// Example: 'https://api.example.com'
  static const String baseUrl = 'https://reqres.in/api';

  // ── Auth endpoints ──────────────────────────────────────────────────────────

  /// POST  /login  — { email, password }
  static const String login = '/login';

  /// POST  /register  — { email, password }
  static const String register = '/register';
}
