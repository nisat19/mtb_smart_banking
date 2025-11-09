import 'dart:core';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/last_topup_response.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/topup_bundle_request.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/topup_bundle_response.dart';
import 'package:tuple/tuple.dart';

class MobileRechargeViewModel {
  final Ref ref;
  MobileRechargeViewModel(this.ref);

  // last topup info
  Future<LastTopupResponse> getLastTopUpInfoList() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref.watch(apiServiceProvider).gelastTopupInfoList(requestInnerModel);
  }

  Future<FundTransferResponse?> getRechargeFundTransferResponseDetails(
      FundTransferRequestData data, String serviceType) async {
    var globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    FundTransferRequest req = FundTransferRequest(
        globalRequest: globalRequest, data: data, serviceType: serviceType);
    return ref.watch(apiServiceProvider).getFundTransferResponse(req);
    }



  //  Future<MicrositeRedirectResp> getMicrositeRedirect(
  //     String url, String type) async {
  //   var result = await AppHelper.getGlobalRequestModel(ref, '');

  //   GlobalRequest globalRequest = result;
  //   return ref.watch(apiServiceProvider).getMicrositeRedirect(
  //       MicrositeRedirectReq(
  //           data: MicrositeRedirectReqData(micrositeRedirectUrl: url),
  //           globalRequest: globalRequest,
  //           serviceType: await AppHelper.getEncypted(type)));
  // }

  //Get topup bundle offer
  Future<TopupBundleResponse> topUpBundleRequestResponse(
      String operatorId, String paymentType) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final requestData =
        TopupBundleData(operatorId: await AppHelper.getEncypted(operatorId), paymentType: await AppHelper.getEncypted(paymentType));

    final reqDom =
        TopupBundleRequest(data: requestData, globalRequest: globalRequest);

    TopupBundleResponse responseDOM =
        await ref.watch(apiServiceProvider).getRechargeBundleResponse(reqDom);
    return responseDOM;
  }
}

final viewModelProvider = Provider((ref) => MobileRechargeViewModel(ref));

final lastTopUpInfoListProvider =
    FutureProvider.autoDispose<LastTopupResponse>((ref) async {
  return ref.watch(viewModelProvider).getLastTopUpInfoList();
});

// final topUpBundleOfferProvider = FutureProvider.autoDispose
//     .family<TopupBundleResponse?, Tuple2<String, String>>((ref, arg) async {
//   return ref
//       .watch(viewModelProvider)
//       .topUpBundleRequestResponse(arg.item1, arg.item2);
// });

final topUpBundleOfferProvider = FutureProvider.autoDispose
    .family<TopupBundleResponse, Tuple2>((ref, args) async {
  return ref
      .watch(viewModelProvider)
      .topUpBundleRequestResponse(args.item1, args.item2);
});


final rechargeGetTransferProvider = FutureProvider.autoDispose.family<FundTransferResponse?,
    Tuple2<FundTransferRequestData, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getRechargeFundTransferResponseDetails(arg.item1, arg.item2);
});
