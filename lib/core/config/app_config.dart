class AppConfig {
  const AppConfig({
    required this.baseUrl,
    required this.apiKey,
    required this.apiSecret,
    required this.settingsDocName,
  });

  final String baseUrl;
  final String apiKey;
  final String apiSecret;
  final String settingsDocName;

  String get token => '$apiKey:$apiSecret';
}
