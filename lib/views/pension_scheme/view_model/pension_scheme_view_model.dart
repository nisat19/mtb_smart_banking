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
import 'package:mtb_smart_banking/views/history/models/history_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/history_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/pension_scheme_model.dart';
import 'package:tuple/tuple.dart';

class PensionSchemeViewModel {
  final Ref ref;
  PensionSchemeViewModel(this.ref);

  Future<GetBillResModel> fetchGetBillInfo(Map<String, String> data,
      String billNo, String serviceType, String paymentType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    GetBillModel req = GetBillModel(
        globalRequest: result,
        data: GetBillReqData(billNo: billNo, paymentType: paymentType),
        serviceType: serviceType);
    return ref.watch(apiServiceProvider).getBillInformation(req);
  }

  Future<HistoryResponseDOM> fetchTransferPaymentHistoryData(
      String transferPaymentType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    HistoryRequestDOM requestDOM = HistoryRequestDOM(
      data: HistoryRequestData(
          dateFrom: '',
          dateTo: '',
          mFSTypeId: '',
          historyFor: await transferPaymentType.encrypted()),
      globalRequest: result,
    );
    return ref.watch(apiServiceProvider).getTransferPaymentHistory(requestDOM);
  }

  Future<CommonHistoryResp> fetchHistoryList(String transferPaymentType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    CommonHistoryReq requestDOM = CommonHistoryReq(
      data: CommonHistoryReqData(
          dateFrom: '',
          dateTo: '',
          historyFor: await transferPaymentType.encrypted()),
      globalRequest: result,
    );
    return ref.watch(apiServiceProvider).getHistoryList(requestDOM);
  }
}

final viewModelProvider = Provider((ref) => PensionSchemeViewModel(ref));

final getBillProvider = FutureProvider.autoDispose.family<GetBillResModel,
    Tuple4<Map<String, String>, String, String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .fetchGetBillInfo(arg.item1, arg.item2, arg.item3, arg.item4);
});

final getTransferPaymentHistoryProvider = FutureProvider.autoDispose
    .family<HistoryResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchTransferPaymentHistoryData(arg);
});

final getListHistoryProvider = FutureProvider.autoDispose
    .family<CommonHistoryResp, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchHistoryList(arg);
});
