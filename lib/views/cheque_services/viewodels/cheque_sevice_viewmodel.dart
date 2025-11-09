/*
 * Created on Mon Sep 30 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Modified: Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_list_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_details_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/positive_pay_request_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/stop_cheque_request_dom.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_request_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:tuple/tuple.dart';

class ChequeSeviceViewmodel {
  final Ref ref;

  ChequeSeviceViewmodel(this.ref);

  //Get Own Account Summery by specific service Type
  Future<OwnAccountSummeryResponse> ownAccountSumeryResponse(
      String serviceType) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final reqDom = OwnAccountSummeryRequest(
        globalRequest: globalRequest,
        serviceType: await serviceType.encrypted());

    OwnAccountSummeryResponse responseDOM =
        await ref.watch(apiServiceProvider).getOwnAccountSummeryList(reqDom);
    return responseDOM;
  }

  //Get Inward Outward Cheque List
  Future<InwardOutwardChequeResponse> getInwardOutwardChequeList(
      String accountCardNo, String chequeType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    InwardOutwardChequeRequest request = InwardOutwardChequeRequest(
        globalRequest: result,
        data: InwardOutwardChequeRequestData(
            accountNo: await accountCardNo.encrypted(),
            chequeType: await chequeType.encrypted()));
    return ref.watch(apiServiceProvider).getInwardOutwardChequeList(request);
  }

  //Get Inward Outward Cheque Details
  Future<InwardOutwardChequeDetailsResponse> getInwardOutwardChequeDetails(
      InwardOutwardChequeResponseData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    InwardOutwardChequeDetailsRequestData requestData =
        InwardOutwardChequeDetailsRequestData(
            accountNo: await data.accountNum?.encrypted(),
            chequeType: await data.chequeType?.encrypted(),
            itemSequenceNo: await data.itemSeqNum?.encrypted(),
            transactionDate: await data.tranDate?.encrypted());

    InwardOutwardChequeDetailsRequest request =
        InwardOutwardChequeDetailsRequest(
            globalRequest: result, data: requestData);
    return ref.watch(apiServiceProvider).getInwardOutwardChequeImage(request);
  }

  //Cheque List
  Future<ChequeBookSummaryResponse> geAccountChequeListReponse(
      String accountCardNo) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    ChequeBookSummaryRequestData requestData = ChequeBookSummaryRequestData(
        accountNo: await accountCardNo.encrypted());
    ChequeBookSummaryRequest request =
        ChequeBookSummaryRequest(globalRequest: result, data: requestData);

    return ref
        .watch(apiServiceProvider)
        .getChequeBookRequestSummaryResponse(request);
  }

  // account leaf details
  Future<ChequeLeafResponse> geAccountChequeLeafDetailsReponse() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .geAccountChequeLeafList(requestInnerModel);
  }

  Future<CommonGlobalResponse> getChequeBookRequestRsponse(Data requestData) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final reqDom =
        ChequeBookRrquest(globalRequest: globalRequest, data: requestData);

    CommonGlobalResponse responseDOM =
        await ref.watch(apiServiceProvider).doChequeBookRequest(reqDom);
    return responseDOM;
  }

  // account leaf list
  Future<ChequeLeafListResponse> geAccountChequeLeafListReponse(
      String accountCardNo, String chequeNo) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    ChequeLeafListRequestData requestData = ChequeLeafListRequestData(
        accountNo: await accountCardNo.encrypted(),
        chequeNo: await chequeNo.encrypted());
    ChequeLeafListRequest request =
        ChequeLeafListRequest(globalRequest: result, data: requestData);

    return ref.watch(apiServiceProvider).getChequeBookLeafListResponse(request);
  }

  

  //Get MTB Bank List New IBMW Service
  Future<BranchResponseDOM> getMTBBranchList(
      String serviceType, String disId, String bankId, String bankType) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    BranchRequestData requestData =
        BranchRequestData(districtId: disId, bankId: bankId, bankType: bankType);
    BranchRequestDOM requestDOM = BranchRequestDOM(
        globalRequest: result, serviceType: serviceType, data: requestData);
    BranchResponseDOM responseDOM =
        await ref.watch(apiServiceProvider).getOtherBankBranchList(requestDOM);
    return responseDOM;
  }

  // Do Stop Cheque Request
  Future<CommonGlobalResponse> getStopChequeRequest(
      StopChequeRequestData request) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    StopChequeRequest requestData =
        StopChequeRequest(globalRequest: result, data: request);

    return ref
        .watch(apiServiceProvider)
        .getStopChequeRequestResponse(requestData);
  }

  // Positive Pay  Request
  Future<CommonGlobalResponse> getPositivePayRequest(
      PositivePayRequestData request) async { //
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    PositivePayReq requestData =
        PositivePayReq(globalRequest: result, data: request);

    return ref
        .watch(apiServiceProvider)
        .getPositivePayResponse(requestData);
  }
}



final viewModelProvider = Provider((ref) => ChequeSeviceViewmodel(ref));

final ownAccountSummeryProvider = FutureProvider.autoDispose
    .family<OwnAccountSummeryResponse?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).ownAccountSumeryResponse(arg);
});

final getInwardOutwardChequeListProvider = FutureProvider.autoDispose
    .family<InwardOutwardChequeResponse, Tuple2<String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getInwardOutwardChequeList(arg.item1, arg.item2);
});
final getInwardOutwardChequeDetailsProvider = FutureProvider.autoDispose.family<
    InwardOutwardChequeDetailsResponse,
    Tuple2<InwardOutwardChequeResponseData, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getInwardOutwardChequeDetails(arg.item1);
});
final accountChequeListProvider = FutureProvider.autoDispose
    .family<ChequeBookSummaryResponse, String>((ref, arg) async {
  return ref.watch(viewModelProvider).geAccountChequeListReponse(arg);
});

final accountChequeLeafDetailsProvider = FutureProvider.autoDispose<ChequeLeafResponse>((ref) async {
  return ref.watch(viewModelProvider).geAccountChequeLeafDetailsReponse(); //tumpa
});

final accountChequeLeafListProvider = FutureProvider.autoDispose
    .family<ChequeLeafListResponse, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .geAccountChequeLeafListReponse(arg.item1, arg.item2);
});

final doStopChequeProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, StopChequeRequestData>((ref, arg) async {
  return ref.watch(viewModelProvider).getStopChequeRequest(arg);
});

final positivePayProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, PositivePayRequestData>((ref, arg) async {
  return ref.watch(viewModelProvider).getPositivePayRequest(arg);
});

final getMtbBranchListProvider = FutureProvider.autoDispose.family
    <BranchResponseDOM, Tuple4<String, String, String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getMTBBranchList(arg.item1, arg.item2, arg.item3, arg.item4);
});

final chequeBookRequestProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse?, Data>((ref, arg) async {
  return ref.watch(viewModelProvider).getChequeBookRequestRsponse(arg);
});
