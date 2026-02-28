import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationService {
  const PushNotificationService();

  Future<void> initialize({
    required Future<void> Function(String token) onTokenRefresh,
  }) async {
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission(alert: true, badge: true, sound: true);

    final token = await messaging.getToken();
    if (token != null) {
      await onTokenRefresh(token);
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Use your app state/store to surface notifications in-app.
      // ignore: avoid_print
      print('Foreground message: ${message.messageId}');
    });

    FirebaseMessaging.onTokenRefresh.listen(onTokenRefresh);
  }
}
