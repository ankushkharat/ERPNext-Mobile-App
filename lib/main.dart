import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'core/config/app_config.dart';
import 'core/network/frappe_api_service.dart';
import 'core/services/mobile_app_settings_service.dart';
import 'core/services/push_notification_service.dart';
import 'features/dynamic_form/presentation/dynamic_doctype_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  const config = AppConfig(
    baseUrl: 'https://your-erpnext-instance.com',
    apiKey: 'api-key',
    apiSecret: 'api-secret',
    settingsDocName: 'MOBILE-APP-SETTINGS',
  );

  final api = FrappeApiService(config: config);
  final settingsService = MobileAppSettingsService(api);

  final settings = await settingsService.fetchSettings(
    docName: config.settingsDocName,
  );

  const pushService = PushNotificationService();
  await pushService.initialize(
    onTokenRefresh: (token) async {
      await api.createDoc(
        doctype: 'Push Notification Device',
        payload: {'token': token, 'platform': 'mobile'},
      );
    },
  );

  runApp(MyApp(api: api, darkModeEnabled: settings.darkModeEnabled));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.api, required this.darkModeEnabled});

  final FrappeApiService api;
  final bool darkModeEnabled;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ERPNext Mobile',
      themeMode: darkModeEnabled ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: DynamicDocTypeScreen(apiService: api, doctype: 'Sales Order'),
    );
  }
}
