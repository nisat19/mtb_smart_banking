import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/banner_model.dart';
import 'package:mtb_smart_banking/views/auth/model/biometric_login_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/change_password.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_request.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_response.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/response/stepper_one.dart';
import 'package:tuple/tuple.dart';

class AuthViewModel {
  final Ref ref;
  AuthViewModel(this.ref);

  Future<OTPResponse> fetchCustomerOTP(OTPData request) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    OTPRequest otpRequest = OTPRequest(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref.watch(apiServiceProvider).getCustomerOTP(otpRequest);
  }

  Future<StepperOneResponse> notifyCustomerOTP(
      VerifyCustomerOTPData request) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    VerifyCustomerOTPReq otpRequest = VerifyCustomerOTPReq(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref.watch(apiServiceProvider).verifyCustomerOTP(otpRequest);
  }

  Future<AppLoginRes> fetchApplicationLogin(
      AppLoginData request, String encryptedToken) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    AppLoginReq otpRequest = AppLoginReq(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref
        .watch(apiServiceProvider)
        .getApplicationLogin(otpRequest, encryptedToken);
  }

  Future<AppLoginRes> getBiometricLoginResponse(
      BiometricLoginRequestData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    BiometricLoginRequest request = BiometricLoginRequest(
        globalRequest: commonGlobalRequest.globalRequest, data: data);
    return ref.watch(apiServiceProvider).getApplicationBiometricLogin(request);
  }

  Future<AppLoginRes> getSixDigitPINLogin(SixDigitLoginData data) async {
    GlobalRequest commonGlobalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');
    SixDigitLoginDOM request =
        SixDigitLoginDOM(globalRequest: commonGlobalRequest, data: data);
    return ref.watch(apiServiceProvider).getApplicationSixDigitLogin(request);
  }

  Future<AgentLoginResponse> fetchAgentLogin(AgentLoginReqData request) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    AgentLoginRequest otpRequest = AgentLoginRequest(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref.watch(apiServiceProvider).getAgentLogin(otpRequest);
  }

  Future<AppLoginRes> fetchApplicationDeviceAdd(
      AppDeviceAddReqData request) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    AppDeviceAddReq otpRequest = AppDeviceAddReq(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref.watch(apiServiceProvider).getApplicationDeviceAdd(otpRequest);
  }

  Future<AgentLoginResponse> fetchAgentDeviceAdd(
      AgentDeviceAddReqData request) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    AgentDeviceAddRequest otpRequest = AgentDeviceAddRequest(
        globalRequest: commonGlobalRequest.globalRequest, data: request);
    return ref.watch(apiServiceProvider).getAgentDeviceAdd(otpRequest);
  }

  Future<CommonGlobalResponse> fetchAuthSession() async {
    GlobalRequest result = await AppHelper.getGlobalRequestModel(ref, '');
    return ref
        .watch(apiServiceProvider)
        .checkAuthSession(CommonGlobalRequest(globalRequest: result));
  }

  Future<CommonGlobalResponse> fetchChangePassword(
      String newPassword, String oldPassword) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    ChangePasswordReq otpRequest = ChangePasswordReq(
        globalRequest: commonGlobalRequest.globalRequest,
        data: ChangePasswordReqData(
            handle: ref.read(agentInfoDataState).mobileNo,
            newPassword: newPassword,
            oldPassword: oldPassword));
    return ref.watch(apiServiceProvider).changePassword(otpRequest);
  }

  Future<CommonGlobalResponse> fetchSignOut() async {
    GlobalRequest result = await AppHelper.getGlobalRequestModel(ref, '');
    return ref
        .watch(apiServiceProvider)
        .getSignOut(CommonGlobalRequest(globalRequest: result));
  }

  Future<BannerModelResp> fetchLoginBanner() async {
    GlobalRequest result = await AppHelper.getGlobalRequestModel(ref, '');
    return ref
        .watch(apiServiceProvider)
        .getLoginBanner(CommonGlobalRequest(globalRequest: result));
  }
}

final viewModelProvider = Provider((ref) => AuthViewModel(ref));

final otpProvider =
    FutureProvider.autoDispose.family<OTPResponse, OTPData>((ref, arg) async {
  return ref.read(viewModelProvider).fetchCustomerOTP(arg);
});

final verifyOTPProvider = FutureProvider.autoDispose
    .family<StepperOneResponse, VerifyCustomerOTPData>((ref, arg) async {
  return ref.read(viewModelProvider).notifyCustomerOTP(arg);
});

final applicationLoginProvider = FutureProvider.autoDispose
    .family<AppLoginRes, Tuple2<AppLoginData, String>>((ref, arg) async {
  return ref
      .read(viewModelProvider)
      .fetchApplicationLogin(arg.item1, arg.item2);
});

final agentLoginProvider = FutureProvider.autoDispose
    .family<AgentLoginResponse, AgentLoginReqData>((ref, arg) async {
  return ref.read(viewModelProvider).fetchAgentLogin(arg);
});

final appDeviceAddProvider = FutureProvider.autoDispose
    .family<AppLoginRes, AppDeviceAddReqData>((ref, arg) async {
  return ref.read(viewModelProvider).fetchApplicationDeviceAdd(arg);
});

final agentDeviceAddProvider = FutureProvider.autoDispose
    .family<AgentLoginResponse, AgentDeviceAddReqData>((ref, arg) async {
  return ref.read(viewModelProvider).fetchAgentDeviceAdd(arg);
});

final authSessionProvider =
    FutureProvider.autoDispose<CommonGlobalResponse>((ref) async {
  return ref.read(viewModelProvider).fetchAuthSession();
});

final changePasswordProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, Tuple2>((ref, arg) async {
  return ref.read(viewModelProvider).fetchChangePassword(arg.item1, arg.item2);
});

final applicationBiometricLoginProvider = FutureProvider.autoDispose
    .family<AppLoginRes, BiometricLoginRequestData>((ref, arg) async {
  return ref.read(viewModelProvider).getBiometricLoginResponse(arg);
});

final applicationSixDigitLoginProvider = FutureProvider.autoDispose
    .family<AppLoginRes, SixDigitLoginData>((ref, arg) async {
  return ref.read(viewModelProvider).getSixDigitPINLogin(arg);
});

final signOutProvider =
    FutureProvider.autoDispose<CommonGlobalResponse>((ref) async {
  return ref.read(viewModelProvider).fetchSignOut();
});
final bannerProvider = FutureProvider.autoDispose<BannerModelResp>((ref) async {
  return ref.read(viewModelProvider).fetchLoginBanner();
});
