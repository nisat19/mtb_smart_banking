import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_name_complete_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SimpleRegistrationViewModel {
  final Ref ref;
  SimpleRegistrationViewModel(this.ref);

  Future<RegistrationMobileVerificationResponse> getValidateUserMobileReqResponse(
      VerificationData verificationData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequest globalRequest = result;
    globalRequest.sID = verificationData.selfRegistrationReferenceNo;
    final request = RegistrationMobileVerificationRequest(
        data: verificationData, globalRequest: globalRequest);
        return ref.watch(apiServiceProvider).getValidateUserMobileResponse(request);
  }


  Future<CommonGlobalResponse> getSelfRegVerifyMobileReqResponse(
      SelfRegVerifyMobileRequestData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    globalRequest.sID = data.selfRegistrationReferenceNo;

    //final verificationData = VerificationData(userMobileNo: '',selfRegistrationReferenceNo: '',oTPReferenceNumber: '');
    final request = SelfRegVerifyMobileRequest(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getSelfRegVerifyMobileResponse(request);
  }

  Future<SelfRegAccountSummaryResponse> getSelfRegAccountSummaryListReqResponse(
      SelfRegistrationInfo registrationInfo) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequest globalRequest = result;
    globalRequest.sID = registrationInfo.selfRegistrationReferenceNo;
    
    final request = SelfRegAccountSummaryRequest(
        data: AccountSummaryRequestData(
          selfRegistrationReferenceNo: registrationInfo.selfRegistrationReferenceNo,
          os: registrationInfo.os,
          browser: registrationInfo.browser,
        ), globalRequest: globalRequest);
        return ref.watch(apiServiceProvider).getSelfRegAccountSummaryListResponse(request);
  }

  Future<CommonGlobalResponse> getValidateUserNameReqResponse(
      UserData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    globalRequest.sID = data.selfRegistrationReferenceNo;
    final request = ValidateUserNameRequest(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getValidateUserNameResponse(request);
  }

  Future<CommonGlobalResponse> getRegistrationByMobileReqResponse(
      UserProvidedData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    globalRequest.sID = data.selfRegistrationReferenceNo;
    final request = RegistrationByMobileRequest(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getRegistrationByMobileResponse(request);
  }

  Future<SelfRegVerifyAccountResp> fetchSelfRegVerifyAccount(
      SelfRegVerifyAccountReqData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final request = SelfRegVerifyAccountReq(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getSelfRegVerifyAccount(request);
  }

  Future<CommonGlobalResponse> fetchValidateSMSEmailOTP(
      SelfRegVerifyMobileRequestData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final request = SelfRegVerifyMobileRequest(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getValidateSMSEmailOTP(request);
  }

  Future<CommonGlobalResponse> fetchRegistrationByAccountV2(
      RegistrationByAccountV2Data data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final request = RegistrationByAccountV2(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getRegistrationByAccountV2(request);
  }

  Future<SendOtpBySmsEmailResp> fetchSendOtpBySmsEmail(
      SelfRegVerifyMobileRequestData data) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final request = SelfRegVerifyMobileRequest(
        data: data, globalRequest: globalRequest);

    return ref.watch(apiServiceProvider).getSendOtpBySmsEmail(request);
  }
}

final viewModelProvider = Provider((ref) => SimpleRegistrationViewModel(ref));

final validateUserMobileProvider = FutureProvider.autoDispose
    .family<RegistrationMobileVerificationResponse, VerificationData>((ref, args) async {
  return ref.watch(viewModelProvider).getValidateUserMobileReqResponse(args);
});


final selfRegVerifyMobileProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, SelfRegVerifyMobileRequestData>((ref, args) async {
  return ref.watch(viewModelProvider).getSelfRegVerifyMobileReqResponse(args);
});

final regAccountSummaryListProvider = FutureProvider.autoDispose
    .family<SelfRegAccountSummaryResponse, SelfRegistrationInfo>((ref, args) async {
  return ref.watch(viewModelProvider).getSelfRegAccountSummaryListReqResponse(args);
});

final validateUsernameProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, UserData>((ref, args) async {
  return ref.watch(viewModelProvider).getValidateUserNameReqResponse(args);
});

final registrationByMobileProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, UserProvidedData>((ref, args) async {
  return ref.watch(viewModelProvider).getRegistrationByMobileReqResponse(args);
});

final selfRegVerifyAccountProvider = FutureProvider.autoDispose
    .family<SelfRegVerifyAccountResp, SelfRegVerifyAccountReqData>((ref, args) async {
  return ref.watch(viewModelProvider).fetchSelfRegVerifyAccount(args);
});

final validateSMSEmailOTPProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, SelfRegVerifyMobileRequestData>((ref, args) async {
  return ref.watch(viewModelProvider).fetchValidateSMSEmailOTP(args);
});

final registrationByAccountV2Provider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, RegistrationByAccountV2Data>((ref, args) async {
  return ref.watch(viewModelProvider).fetchRegistrationByAccountV2(args);
});

final sendOtpBySmsEmailProvider = FutureProvider.autoDispose
    .family<SendOtpBySmsEmailResp, SelfRegVerifyMobileRequestData>((ref, args) async {
  return ref.watch(viewModelProvider).fetchSendOtpBySmsEmail(args);
});



