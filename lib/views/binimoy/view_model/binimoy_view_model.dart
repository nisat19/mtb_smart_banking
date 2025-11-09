/*
 * Contributed By : Arifur Rahaman, C2951
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_accept_reject_rtp_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_default_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_direct_pay_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_add_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_set_default_account_req_response.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/rtp_request_dom.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:tuple/tuple.dart';

class DynamicFormViewModel {
  final Ref ref;
  DynamicFormViewModel(this.ref);

  Future<BinimoyUserExistResp> fetchBinimoyCheckUserExist() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getBinimoyCheckUserExist(
        CommonGlobalRequest(globalRequest: globalRequest));
  }

  Future<BinimoyDeviceRegResp> fetchBinimoyRegisterDevice(
      BinimoyDeviceRegReq request) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    request.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).getBinimoyRegisterDevice(request);
  }

  Future<DeviceRegistrationResp> fetchBinimoyDeviceRegistration(
      String deviceId, String iDTPVirtualId) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getBinimoyDeviceRegistration(
        DeviceRegistrationReq(
            deviceId: deviceId,
            iDTPVirtualId: iDTPVirtualId,
            globalRequest: globalRequest));
  }

  Future<BinimoyTransHistoryResp> fetchBinimoyTranHistory(String code) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getBinimoyTranHistory(
        BinimoyTransHistoryReq(
            fromDate: await "".encrypted(),
            toDate: await "".encrypted(),
            serviceCode: await code.encrypted(),
            globalRequest: globalRequest));
  }

  Future<BinimoyAccountDetaiResp> fetchBinimoyAccountDetail() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getBinimoyAccountDetail(globalRequest);
  }

  //Binimoy Beneficiary List
  Future<MTBOtherAccountBeneficiaryResponseDOM> getBinimoyBeneficiaryList(
      String beneficiaryFor) async {
    final beneficiaryForObj = BeneficiaryRequestModel(
        beneficiaryFor: await AppHelper.getEncypted(beneficiaryFor));
    final requestData = MTBOtherAccountBeneficiaryRequestData(
        beneficiaryRequestModel: beneficiaryForObj);
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String serviceType = await AppHelper.getEncypted(beneficiaryFor);
    MTBOtherAccountBeneficiaryRequestDOM requestDOM =
        MTBOtherAccountBeneficiaryRequestDOM(
            globalRequest: result, data: requestData, serviceType: serviceType);

    MTBOtherAccountBeneficiaryResponseDOM responseDOM = await ref
        .watch(apiServiceProvider)
        .getMtbAccountBeneficiary(requestDOM);
    return responseDOM;
  }

  //Binimoy User Details
  Future<BinimoyUserModel> getUserBinimoyDetails() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    return ref.watch(apiServiceProvider).getBinimoyUserDetails(result);
  }

  //Create RTP Request
  Future<RtpCreateResponseModel> getCreateRTPRequest(
      RTPRequestDataModel rtpRequestDataModel,
      OTPServiceVerification otpServiceVerificationModel) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    RTPRequestModel rtpRequestModel = RTPRequestModel(
        globalRequest: result,
        data: rtpRequestDataModel,
        oTPServiceVerification: otpServiceVerificationModel);

    RtpCreateResponseModel responseDOM = await ref
        .watch(apiServiceProvider)
        .getCreateRTPRequest(rtpRequestModel);
    return responseDOM;
  }

  //Binimoy Direct Pay Request
  Future<GlobalResponse> getBinimoyDirectPayRequest(
      MFSFundTransfer mfsFundTransfer,
      OTPServiceVerification otpServiceVerificationModel) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    BinimoyDirectPayRequestDOM rtpRequestModel = BinimoyDirectPayRequestDOM(
        globalRequest: result,
        mFSFundTransfer: mfsFundTransfer,
        oTPServiceVerification: otpServiceVerificationModel);

    GlobalResponse responseDOM = await ref
        .watch(apiServiceProvider)
        .getBinimoyDirectFTResponse(rtpRequestModel);
    return responseDOM;
  }

  //Get RTP Request List
  Future<RtpListResponseModel> getRTPRequestList(bool isRefresh) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel globalRequest =
        GlobalRequestInnerModel(globalRequest: result);

    RtpListResponseModel responseDOM =
        await ref.watch(apiServiceProvider).getRequestedRTPList(globalRequest);
    return responseDOM;
  }

  Future<AddExitingIDTPRespModel> addBinimoyExistingUser(
      AddExitingBinimoyReq model) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    model.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).addBinimoyExistingUser(model);
  }

  //Accept Or Reject RTP Request
  Future<CommonGlobalResponse> getAcceptRejectRTPRequest(
      IDTPGetRequestToPay idtpRequestData,
      OTPServiceVerification otpServiceVerificationModel) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    BinimoyAcceptRejectRtpDom rejectRtpDom = BinimoyAcceptRejectRtpDom(
        globalRequest: result,
        iDTPGetRequestToPay: idtpRequestData,
        oTPServiceVerification: otpServiceVerificationModel);

    CommonGlobalResponse responseDOM = await ref
        .watch(apiServiceProvider)
        .getRTPRequestAcceptRejectResponse(rejectRtpDom);
    return responseDOM;
  }

  Future<GlobalResponse> checkBinimoyValidMFS(CheckValidMFSReq model) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    model.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).checkBinimoyValidMFS(model);
  }

  Future<BinimoyResetPINResp> resetBinimoyPIN() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).binimoyResetPIN(globalRequest);
  }

  Future<BinimoyChangePINResp> changeBinimoyPIN(
      BinimoyChangePINReq model) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    model.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).binimoyChangePIN(model);
  }

  Future<GlobalResponse> addBinimoyAccountReqResponse(
      BinimoyAddAccount model) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    model.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).getAddBinimoyAccountResponse(model);
  }

  Future<BinimoyDefaultAccount> getBinimoyUserDefaultAccountResponse() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel globalRequest =
        GlobalRequestInnerModel(globalRequest: result);

    BinimoyDefaultAccount responseDOM = await ref
        .watch(apiServiceProvider)
        .getBinimoyUserDefaultAccount(globalRequest);
    return responseDOM;
  }

  Future<CommonGlobalResponse> fetchCreateBinimoyUser(
      CreateBinimoyReq model) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    model.globalRequest = result;
    CommonGlobalResponse responseDOM =
        await ref.watch(apiServiceProvider).getCreateBinimoyUser(model);
    return responseDOM;
  }

  Future<BinimoySetDefaultAccountResponse> setDefaultBinimoyAccountResponse(
      BinimoySetDefaultAccountRequest model) async {
    //resetBinimoyPIN
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    model.globalRequest = globalRequest;
    return ref.watch(apiServiceProvider).setDefaultBinimoyAccount(model);
  }

  Future<BinimoyProfileDetaiResp> fetetBinimoyProfileDetail() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getBinimoyProfileDetail(CommonGlobalRequest(globalRequest: globalRequest));
  }
}

final viewModelProvider = Provider((ref) => DynamicFormViewModel(ref));

final binimoyUserCheckProvider =
    FutureProvider.autoDispose<BinimoyUserExistResp>((ref) async {
  return ref.watch(viewModelProvider).fetchBinimoyCheckUserExist();
});

final binimoyRegisterDeviceProvider = FutureProvider.autoDispose
    .family<BinimoyDeviceRegResp, BinimoyDeviceRegReq>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchBinimoyRegisterDevice(arg);
});

final binimoyDeviceRegistrationProvider = FutureProvider.autoDispose
    .family<DeviceRegistrationResp, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .fetchBinimoyDeviceRegistration(arg.item1, arg.item2);
});

final binimoyTranHistoryProvider = FutureProvider.autoDispose
    .family<BinimoyTransHistoryResp, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchBinimoyTranHistory(arg);
});

final binimoyAccountDetailProvider =
    FutureProvider.autoDispose<BinimoyAccountDetaiResp>((ref) async {
  return ref.watch(viewModelProvider).fetchBinimoyAccountDetail();
});

final binimoyBeneficiaryListProvider = FutureProvider.autoDispose
    .family<MTBOtherAccountBeneficiaryResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getBinimoyBeneficiaryList(arg);
});

final binimoyUserDetailsProvider =
    FutureProvider.autoDispose<BinimoyUserModel>((ref) async {
  return ref.watch(viewModelProvider).getUserBinimoyDetails();
});

final binimoyCreateRTPResProvider = FutureProvider.autoDispose.family<
    RtpCreateResponseModel,
    Tuple2<RTPRequestDataModel, OTPServiceVerification>>((ref, arg) async {
  return ref.watch(viewModelProvider).getCreateRTPRequest(arg.item1, arg.item2);
});
final binimoyDirectPayResponseProvider = FutureProvider.autoDispose
    .family<GlobalResponse, Tuple2<MFSFundTransfer, OTPServiceVerification>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getBinimoyDirectPayRequest(arg.item1, arg.item2);
});

final binimoyBinimoyExistingProvider = FutureProvider.autoDispose
    .family<AddExitingIDTPRespModel, AddExitingBinimoyReq>((ref, arg) async {
  return ref.watch(viewModelProvider).addBinimoyExistingUser(arg);
});

final rtpRequestListProvider = FutureProvider.autoDispose
    .family<RtpListResponseModel, bool>((ref, arg) async {
  return ref.watch(viewModelProvider).getRTPRequestList(arg);
});

final binimoyAcceptRejectRTPProvider = FutureProvider.autoDispose.family<
    CommonGlobalResponse,
    Tuple2<IDTPGetRequestToPay, OTPServiceVerification>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getAcceptRejectRTPRequest(arg.item1, arg.item2);
});
final binimoyValidMFSProvider = FutureProvider.autoDispose
    .family<GlobalResponse, CheckValidMFSReq>((ref, arg) async {
  return ref.watch(viewModelProvider).checkBinimoyValidMFS(arg);
});

final binimoyResetPINProvider =
    FutureProvider.autoDispose<BinimoyResetPINResp>((ref) async {
  return ref.watch(viewModelProvider).resetBinimoyPIN();
});

final binimoyChangePINProvider = FutureProvider.autoDispose
    .family<BinimoyChangePINResp, BinimoyChangePINReq>((ref, arg) async {
  return ref.watch(viewModelProvider).changeBinimoyPIN(arg);
});
final binimoyAddAccountProvider = FutureProvider.autoDispose
    .family<GlobalResponse, BinimoyAddAccount>((ref, arg) async {
  return ref.watch(viewModelProvider).addBinimoyAccountReqResponse(arg);
});

final binimoyDefaultAccountProvider =
    FutureProvider.autoDispose<BinimoyDefaultAccount>((ref) async {
  return ref.watch(viewModelProvider).getBinimoyUserDefaultAccountResponse();
});

final createBinimoyProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, CreateBinimoyReq>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchCreateBinimoyUser(arg);
});

final binimoySetDefaultAccountProvider = FutureProvider.autoDispose
    .family<BinimoySetDefaultAccountResponse, BinimoySetDefaultAccountRequest>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).setDefaultBinimoyAccountResponse(arg);
});

final binimoyProfileProvider = FutureProvider.autoDispose
    <BinimoyProfileDetaiResp>(
        (ref) async {
  return ref.watch(viewModelProvider).fetetBinimoyProfileDetail();
});
