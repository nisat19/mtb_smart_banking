import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/toll_payment/data_model/beneficiary_formdata_request_response.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:tuple/tuple.dart';

class EkpassViewModel {
  final Ref ref;
  EkpassViewModel(this.ref);

  Future<FeesPaymentRes?> getEkPassGetPaymentInfo(
      Map<String, dynamic> data, String serviceType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    FeesPaymentReq req = FeesPaymentReq(
        globalRequest: result, data: data, serviceType: serviceType);
    return ref.watch(apiServiceProvider).getFeesGetPayment(req);
  }

  Future<Tuple2<BeneficiaryFormDataResponse, String>>
      getEkPassBeneficiaryDetailsFormData(String serviceType) async {
    String serviceTypeEnc = await serviceType.encrypted();
    if (await ConnectionStatusSingleton.getInstance().checkConnection()) {
      final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
      // return ref.watch(apiServiceProvider).getEkPassGetBeneficiaryFormData(
      //     GlobalRequestServiceType(
      //         globalRequest: globalRequest, serviceType: serviceTypeEnc));

      BeneficiaryFormDataResponse responseDOM = await ref
          .watch(apiServiceProvider)
          .getEkPassGetBeneficiaryFormData(GlobalRequestServiceType(
              globalRequest: globalRequest, serviceType: serviceTypeEnc));

      return Tuple2(
          responseDOM,
          await AppHelper.getDecrypted(
              responseDOM.globalResponse.executionMessage ?? ""));
        } else {
      return Tuple2(
          BeneficiaryFormDataResponse(
              globalResponse:
                  GlobalResponse(isValid: false, executionMessage: "")),
          'Internet is not available.  Please try again');
    }
  }

  /*Get ekPass Beneficiary List*/
  Future<Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>>
      getEkPassBenListProvider(String beneficiaryFor) async {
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
    return Tuple2(
        responseDOM.data ?? [],
        await AppHelper.getDecrypted(
            responseDOM.globalResponse.executionMessage ?? ""));
    }

  /*Get ekPass ben save or delete */
  Future<SaveOrDeleteBeneficiaryResponse?> getEkPassBenSaveOrDeleteResponse(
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
}

final viewModelProvider = Provider((ref) => EkpassViewModel(ref));

final ekPassGetPaymentProvider = FutureProvider.autoDispose
    .family<FeesPaymentRes?, Tuple2<Map<String, dynamic>, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getEkPassGetPaymentInfo(arg.item1, arg.item2);
});

final ekPassBeneficiaryDataProvider = FutureProvider.autoDispose
    .family<Tuple2<BeneficiaryFormDataResponse, String>,
    String>((ref, arg) async {
  return ref.watch(viewModelProvider).getEkPassBeneficiaryDetailsFormData(arg); //done
});

final ekPassSavedBenProvider = FutureProvider.autoDispose.family<
    Tuple2<List<MTBOtherAccountBeneficiaryResponseData>, String>,
    String>((ref, arg) async {
  return ref.watch(viewModelProvider).getEkPassBenListProvider(arg); //get Ben list
});

final ekPassBenSaveOrDeleteProvider = FutureProvider.autoDispose.family<
    SaveOrDeleteBeneficiaryResponse?,
    Tuple7<BeneficiaryData, TokenData, String, String, String, String, String >>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getEkPassBenSaveOrDeleteResponse(arg.item1, arg.item2, arg.item3, arg.item4, arg.item5, arg.item6, arg.item7);
});
