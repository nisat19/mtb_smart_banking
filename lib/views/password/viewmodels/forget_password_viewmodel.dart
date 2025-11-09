/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_res_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_change_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_Verification_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_final_request.dart';
import 'package:mtb_smart_banking/views/password/models/password_sms_email_verify_dom.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tuple/tuple.dart';

class ForgetPasswordViewmodel {
  final Ref ref;

  ForgetPasswordViewmodel(this.ref);

  Future<PasswordResetVerificationResDOM> getForgetPasswordVerification(
      String accCardNo, String userId) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appVersion = packageInfo.version.replaceAll('.', '');

    PasswordResetVerificationReqData reqData = PasswordResetVerificationReqData(
        appVersion: await appVersion.encrypted(),
        accountOrCardNo: await accCardNo.encrypted(),
        username: await userId.encrypted());
    PasswordResetVerificationReqDOM reqDOM =
        PasswordResetVerificationReqDOM(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).forgetPasswordVerify(reqDOM);
  }

  Future<PasswordSmsEmailVerifyResDom> getVerifyEmailSmsResponse(
      PasswordSmsEmailVerifyReqData requestData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    PasswordSmsEmailVerifyReqData reqData = PasswordSmsEmailVerifyReqData(
        appVersion: await packageInfo.version.replaceAll('.', '').encrypted(),
        resetReferenceCode: requestData.resetReferenceCode,
        oTPReferenceCode: requestData.oTPReferenceCode,
        verificationCode: await requestData.verificationCode!.encrypted(),
        verificationMedia: await requestData.verificationMedia!.encrypted());
    PasswordSmsEmailVerifyReqDom reqDOM =
        PasswordSmsEmailVerifyReqDom(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).verifySmsEmailOtp(reqDOM);
  }

  Future<PasswordSmsEmailVerifyResDom> resendEmailSmsResponse(
      ResendSmsEmailOTPReqData requestData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    ResendSmsEmailOTPReqData reqData = ResendSmsEmailOTPReqData(
        appVersion: packageInfo.version.replaceAll('.', ''),
        resetReferenceCode: requestData.resetReferenceCode,
        verificationMedia: await requestData.verificationMedia!.encrypted());
    ResendSmsEmailOTPReqDOM reqDOM =
        ResendSmsEmailOTPReqDOM(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).resendSmsEmailOtp(reqDOM);
  }

  Future<CommonGlobalResponse> getPasswordResetRequest(
      PasswordResetFinalRequestData requestData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    PasswordResetFinalRequestData reqData = PasswordResetFinalRequestData(
        resetReferenceCode: requestData.resetReferenceCode,
        oTPReferenceCode: requestData.oTPReferenceCode,
        newPassword: await requestData.newPassword!.encrypted(),
        confirmPassword: await requestData.confirmPassword!.encrypted());
    PasswordResetFinalRequestDOM reqDOM =
        PasswordResetFinalRequestDOM(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).passwordResetRequest(reqDOM);
  }

  //Get Module's Configurations
  Future<ModuleConfigurationResDom> getModuleConfiguration(
      String configName) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    final reqData =
        ModuleConfigurationReqData(configName: await configName.encrypted());
    final request =
        ModuleConfigurationReqDom(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).getModuleConfiguration(request);
  }

  //Change Password Response
  Future<CommonGlobalResponse> getChangePasswordResponse(
      PasswordChangeReqData requestData) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    final reqData = PasswordChangeReqData(
        currentPassword: await requestData.currentPassword!.encrypted(),
        newPassword: await requestData.newPassword!.encrypted(),
        confirmNewPassword: await requestData.confirmNewPassword!.encrypted());
    final request = PasswordChangeReqDom(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).getChangePasswordResponse(request);
  }
}

final viewModelProvider = Provider((ref) => ForgetPasswordViewmodel(ref));

final forgetPasswordVerifyProvider = FutureProvider.autoDispose
    .family<PasswordResetVerificationResDOM, Tuple2<String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getForgetPasswordVerification(arg.item1, arg.item2);
});

final verifySmsEmailOtp = FutureProvider.autoDispose
    .family<PasswordSmsEmailVerifyResDom, PasswordSmsEmailVerifyReqData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getVerifyEmailSmsResponse(arg);
});

final resendSmsEmailOtpProvider = FutureProvider.autoDispose
    .family<PasswordSmsEmailVerifyResDom, ResendSmsEmailOTPReqData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).resendEmailSmsResponse(arg);
});

final resetPasswordProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, PasswordResetFinalRequestData>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getPasswordResetRequest(arg);
});

final moduleConfigurationResProvider = FutureProvider.autoDispose
    .family<ModuleConfigurationResDom, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getModuleConfiguration(arg);
});

final changePasswordResProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, PasswordChangeReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).getChangePasswordResponse(arg);
});
