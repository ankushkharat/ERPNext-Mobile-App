class MobileAppSettings {
  const MobileAppSettings({
    required this.primaryColorHex,
    required this.darkModeEnabled,
    required this.featureFlags,
    required this.defaultLandingDocType,
  });

  final String primaryColorHex;
  final bool darkModeEnabled;
  final Map<String, bool> featureFlags;
  final String defaultLandingDocType;

  factory MobileAppSettings.fromJson(Map<String, dynamic> json) {
    final flags = (json['feature_flags'] as Map<String, dynamic>? ?? {})
        .map((key, value) => MapEntry(key, value == true));

    return MobileAppSettings(
      primaryColorHex: json['primary_color'] as String? ?? '#1565C0',
      darkModeEnabled: json['dark_mode_enabled'] == true,
      featureFlags: flags,
      defaultLandingDocType:
          json['default_landing_doctype'] as String? ?? 'ToDo',
    );
  }
}
