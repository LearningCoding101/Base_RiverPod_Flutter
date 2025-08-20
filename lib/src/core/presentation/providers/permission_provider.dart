import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/src/core/utils/permission_util.dart';
import 'package:permission_handler/permission_handler.dart';

final permissionStatusProvider = StateNotifierProvider<PermissionStatusNotifier,
    Map<Permission, PermissionStatus>>(
  (ref) => PermissionStatusNotifier(),
);

class PermissionStatusNotifier
    extends StateNotifier<Map<Permission, PermissionStatus>> {
  PermissionStatusNotifier() : super({});

  Future<void> requestAllPermissions() async {
    final statusList = await PermissionUtil.requestAll();
    state = statusList;
  }

  Future<void> checkAllPermissions() async {
    final statusList = await PermissionUtil.checkAll();

    state = statusList;
  }
}
