import 'dart:core';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/views/beneficiary/model/uoload_beneficiary_image_request.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:tuple/tuple.dart';

class MfsTransferViewModel {
  final Ref ref;
  MfsTransferViewModel(this.ref);

  Future<FundTransferResponse?> getFundTransferResponseDetails(
      FundTransferRequestData data, String serviceType) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    FundTransferRequest req = FundTransferRequest(
        globalRequest: globalRequest, data: data, serviceType: serviceType);
    return ref.watch(apiServiceProvider).getFundTransferResponse(req);
    }



  /*Get MFS Beneficiary List*/
  Future<Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>>
      getMfsBenListProvider(String beneficiaryFor) async {
    final beneficiaryForObj = BeneficiaryRequestModel(
        beneficiaryFor: await AppHelper.getEncypted(beneficiaryFor));
    final requestData = MTBOtherAccountBeneficiaryRequestData(
        beneficiaryRequestModel: beneficiaryForObj);
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    String serviceType = await AppHelper.getEncypted(beneficiaryFor);
    MTBOtherAccountBeneficiaryRequestDOM requestDOM =
        MTBOtherAccountBeneficiaryRequestDOM(
            globalRequest: globalRequest,
            data: requestData,
            serviceType: serviceType);

    MTBOtherAccountBeneficiaryResponseDOM responseDOM = await ref
        .watch(apiServiceProvider)
        .getMtbAccountBeneficiary(requestDOM);
    /*if (responseDOM.data!.isNotEmpty) {
      return Tuple2(
          responseDOM.data ?? [],
          await AppHelper.getDecrypted(
              responseDOM.globalResponse.executionMessage ?? ""));
    } else {
      return Tuple2(
          responseDOM.data ?? [],
          await AppHelper.getDecrypted(
              "No beneficiary found" ?? ""));
    }*/
    return Tuple2(
        responseDOM.data ?? [],
        responseDOM.globalResponse.executionMessage != null ? await AppHelper.getDecrypted(
            responseDOM.globalResponse.executionMessage ?? "") : "");
    }

  /*Future<FundTransferResponse?> getFundTransferResponseDetails(
      FundTransferRequestData data, String serviceType) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    if (globalRequest != null) {
      FundTransferRequest req = FundTransferRequest(
          globalRequest: globalRequest, data: data, serviceType: serviceType);
      return ref.watch(apiServiceProvider).getFundTransferResponse(req);
    } else {
      return null;
    }
  } */

  /*Get MFS ben save or delete */
  Future<SaveOrDeleteBeneficiaryResponse?> getMfsBenSaveOrDeleteResponse(
      BeneficiaryData data,
      TokenData tokenData,
      String sessionRefId,
      String requestIP,
      String requestRefId,
      String serviceType,
      String benServiceFor) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    SaveOrDeleteBeneficiaryRequest req = SaveOrDeleteBeneficiaryRequest(
        globalRequest: globalRequest,
        data: data,
        tokenData: tokenData,
        sessionRefId: sessionRefId,
        requestIP: requestIP,
        requestRefId: requestRefId,
        serviceType: serviceType);
    return ref.watch(apiServiceProvider).getSaveOrDeleteBeneficiary(req,benServiceFor);
    }

  //upload ben image Response
  Future<CommonGlobalResponse> getUploadBeneficiaryImageResponse(
      BeneficiaryImageData requestData) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    final request = UploadBeneficiaryImageRequest(globalRequest: result, data: requestData);
    return ref.watch(apiServiceProvider).uploadBeneficiaryImageRequest(request);
  }
}

final viewModelProvider = Provider((ref) => MfsTransferViewModel(ref));

/*final mfsGetTransferProvider = FutureProvider.autoDispose
    .family<FundTransferResponse?, FundTransferRequestData, String>((ref, arg, serviceType) async {
  return ref.watch(viewModelProvider).getFundTransferResponseDetails(arg,serviceType);
}); */

// final mfsGetTransferProvider = FutureProvider.autoDispose
//     .family<FundTransferResponse?, FundTransferRequestData>((ref, arg) async {
//   return ref
//       .watch(viewModelProvider)
//       .getFundTransferResponseDetails(arg, ""); //check
// });

final mfsGetTransferProvider = FutureProvider.autoDispose.family<FundTransferResponse?,
    Tuple2<FundTransferRequestData, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getFundTransferResponseDetails(arg.item1, arg.item2);
});

final mfsSavedBenProvider = FutureProvider.autoDispose.family<
    Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>,
    String>((ref, arg) async {
  return ref.watch(viewModelProvider).getMfsBenListProvider(arg);
});


final mfsBenSaveOrDeleteProvider = FutureProvider.autoDispose.family<
    SaveOrDeleteBeneficiaryResponse?,
    Tuple7<BeneficiaryData, TokenData, String, String, String, String, String >>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getMfsBenSaveOrDeleteResponse(arg.item1, arg.item2, arg.item3, arg.item4, arg.item5, arg.item6, arg.item7);
});

final uploadBeneficiaryImageProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, BeneficiaryImageData>((ref, arg) async {
  return ref.watch(viewModelProvider).getUploadBeneficiaryImageResponse(arg);
});
