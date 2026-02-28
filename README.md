# ERPNext Metadata-Driven Flutter App (Starter)

This starter shows how to build a dynamic Flutter app backed by ERPNext/Frappe DocType metadata.

## Suggested project structure

```text
lib/
  core/
    config/
      app_config.dart
    models/
      mobile_app_settings.dart
    network/
      frappe_api_service.dart
    services/
      mobile_app_settings_service.dart
      push_notification_service.dart
  features/
    dynamic_form/
      presentation/
        dynamic_doctype_screen.dart
  main.dart
```

## Core flow

1. `FrappeApiService` authenticates requests with API key/secret token and exposes CRUD helpers.
2. `getDocTypeMetadata` fetches DocType schema via `/api/method/frappe.desk.form.load.getdoc`.
3. `MobileAppSettingsService` pulls app-wide settings from custom `Mobile App Settings` DocType.
4. `PushNotificationService` initializes FCM, requests token, and forwards it to ERPNext for the Frappe Push Notifications app.

## Notes

- Replace `baseUrl`, API credentials, and Firebase initialization config with real values.
- Ensure your ERPNext site has the custom `Mobile App Settings` DocType and API permission rules.
- Token registration payload can be adapted to the exact DocType fields used by your push notification setup.
