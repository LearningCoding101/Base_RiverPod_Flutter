import 'package:permission_handler/permission_handler.dart';

class PermissionUtil {
  static final List<Permission> _permissions = [
    Permission.camera,
    Permission.microphone,
    Permission.locationWhenInUse,
    Permission.storage, // Android only
    Permission.photos, // iOS only
    Permission.notification,
  ];

  static Future<Map<Permission, PermissionStatus>> requestAll() async {
    final status = await _permissions.request();
    return status;
  }

  static Future<Map<Permission, PermissionStatus>> checkAll() async {
    final Map<Permission, PermissionStatus> result = {};
    for (final permission in _permissions) {
      result[permission] = await permission.status;
    }
    return result;
  }
}
