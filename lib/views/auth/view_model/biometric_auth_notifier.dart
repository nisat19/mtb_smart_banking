import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/auth/view_model/biometric_auth_service.dart';

class BiometricAuthNotifier extends StateNotifier<bool> {
  final BiometricAuthService _authService;

  BiometricAuthNotifier(this._authService) : super(false) {
    _loadBiometricStatus();
  }

  Future<void> _loadBiometricStatus() async {
    state = await _authService.getBiometricAccessStatus();
  }

  Future<bool> authenticate() async {
    final isAuthenticated = await _authService.authenticateWithBiometrics();
    return isAuthenticated;
  }

  Future<void> disableBiometric() async {
    state = false;
    await _authService.storeBiometricAccessStatus(false);
  }

  Future<void> setBiometricBiometricStatus(bool status) async {
    state = status;
    await _authService.storeBiometricAccessStatus(status);
  }

  Future<String?> getDeviceId() async {
    if (Platform.isAndroid) {
      return await AppHelper.getSecureAndroidID('');
    } else if (Platform.isIOS) {
      final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor; // Unique ID for iOS
    }
    return null;
  }
}

final biometricAuthProvider =
    StateNotifierProvider<BiometricAuthNotifier, bool>(
  (ref) => BiometricAuthNotifier(BiometricAuthService()),
);
