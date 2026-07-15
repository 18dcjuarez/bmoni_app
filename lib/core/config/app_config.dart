class AppConfig {
  const AppConfig._();

  /// Override with: flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000
  /// (Android emulator can't see the host's localhost; iOS simulator can.)
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );
}
