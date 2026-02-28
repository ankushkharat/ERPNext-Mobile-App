import '../models/mobile_app_settings.dart';
import '../network/frappe_api_service.dart';

class MobileAppSettingsService {
  const MobileAppSettingsService(this._apiService);

  final FrappeApiService _apiService;

  Future<MobileAppSettings> fetchSettings({
    required String docName,
  }) async {
    final data = await _apiService.getDoc(
      doctype: 'Mobile App Settings',
      name: docName,
    );

    return MobileAppSettings.fromJson(data);
  }
}
