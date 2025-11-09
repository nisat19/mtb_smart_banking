/*
 * Created on Mon Sep 30 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_enable_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_register_dom.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/biometric_status_change_request.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/profile_setting.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:tuple/tuple.dart';

class ProfileSettingViewmodel {
  final Ref ref;

  ProfileSettingViewmodel(this.ref);

//Update Biometric Status
  Future<CommonGlobalResponse> getBiometricStatus(
      String deviceId, bool isBiometricEnable) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    BiometricStatusChangeRequestData data = BiometricStatusChangeRequestData(
        enable: isBiometricEnable, deviceUniqueId: await deviceId.encrypted());

    BiometricStatusChangeRequest request =
        BiometricStatusChangeRequest(globalRequest: result, data: data);

    return ref.watch(apiServiceProvider).getBiometricEnabled(request);
  }

  Future<UserProfileResp> fetchUserProfileSetting() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    CommonGlobalRequest request = CommonGlobalRequest(globalRequest: result);

    return ref.watch(apiServiceProvider).getUserProfileSetting(request);
  }

  Future<CommonGlobalResponse> updateEcommerceProfileSetting(
      bool status) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    UpdateUserProfileReq request = UpdateUserProfileReq(
        globalRequest: result, data: UpdateUserProfileReqData(enable: status));

    return ref.watch(apiServiceProvider).updateEcommerceProfileSetting(request);
  }

  //Register Six Digit Login Pin
  Future<SixDigitLoginPinRegisterResponseDOM> registerSixDigitLoginPin(
      SixDigitLoginPinRegisterRequestData requestData) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    SixDigitLoginPinRegisterRequestDOM request =
        SixDigitLoginPinRegisterRequestDOM(
            globalRequest: result, data: requestData);

    return ref.watch(apiServiceProvider).getSixDigitPinRegistrationPin(request);
  }

  //Get Six Digit PIN Enable Disable Response
  Future<CommonGlobalResponse> getSixDigitPinEnableDisableResponse(
      SixDigitLoginPinEnableRequestData reqData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    SixDigitLoginPinEnableRequestDOM req =
        SixDigitLoginPinEnableRequestDOM(globalRequest: result, data: reqData);

    return ref.watch(apiServiceProvider).enableDisableSixDigitLogin(req);
  }
}

final viewModelProvider = Provider((ref) => ProfileSettingViewmodel(ref));

final biometricStatusProvide = FutureProvider.autoDispose
    .family<CommonGlobalResponse, Tuple2<String, bool>>((ref, arg) async {
  return ref.watch(viewModelProvider).getBiometricStatus(arg.item1, arg.item2);
});

final userProfileRespProvider =
    FutureProvider.autoDispose<UserProfileResp>((ref) async {
  return ref.watch(viewModelProvider).fetchUserProfileSetting();
});

final updateEcommerceProfileProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, bool>((ref, arg) async {
  return ref.watch(viewModelProvider).updateEcommerceProfileSetting(arg);
});

final registerSixDigitLoginPinProvider = FutureProvider.autoDispose.family<
    SixDigitLoginPinRegisterResponseDOM,
    SixDigitLoginPinRegisterRequestData>((ref, arg) async {
  return ref.watch(viewModelProvider).registerSixDigitLoginPin(arg);
});
final registerSixDigitPinChangeProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, SixDigitLoginPinEnableRequestData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getSixDigitPinEnableDisableResponse(arg);
});
