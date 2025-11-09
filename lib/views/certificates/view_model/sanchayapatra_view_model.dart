import 'dart:core';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/certificates/model/currency_dom.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_download_request.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_download_response.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_summary_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:tuple/tuple.dart';

class SanchayapatraViewModel {
  final Ref ref;
  SanchayapatraViewModel(this.ref);

  // last topup info
  Future<SanchayapatraSummaryResponse>
      getSanchayapatraSummaryResponseList() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .getSanchayapatraSummaryList(requestInnerModel);
  }

  //Get Sanchayapatra certificate Download
  Future<SanchayapatraDownloadResponse> getSanchayapatraDownloadResponse(
      String downloadTypeStr, String documentIdStr) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');
    final requestData = SanchayapatraSourceData(
        downloadType: await AppHelper.getEncypted(downloadTypeStr),
        documentId: await AppHelper.getEncypted(documentIdStr));

    final reqDom = SanchayapatraDownloadRequest(
        data: requestData, globalRequest: globalRequest);

    SanchayapatraDownloadResponse responseDOM = await ref
        .watch(apiServiceProvider)
        .getSanchayapatraDownloadResponseData(reqDom);
    return responseDOM;
  }

  //Get Solvency Certificate Download
  Future<AccountTransactionResDOM> getSolvencyCertHistory() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    AccountTransactionReqData regData = AccountTransactionReqData(
        accountOrCardNo: '',
        fromDate: '',
        toDate: '',
        month: '',
        year: '',
        statementType: await 'SolvencyCertificate'.encrypted(),
        noOfTrx: '');
    AccountTransactionReqDOM regDOM =
        AccountTransactionReqDOM(globalRequest: globalRequest, data: regData);
    return ref.watch(apiServiceProvider).getAccountTransaction(regDOM);
  }

  //Get Currency
  Future<CurrencyResponseDom> getCurrency(String serviceType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    CurrencyRequestDom requestDom = CurrencyRequestDom(
        globalRequest: globalRequest,
        serviceType: await serviceType.encrypted());
    return ref.watch(apiServiceProvider).getCurrency(requestDom);
  }
}

final viewModelProvider = Provider((ref) => SanchayapatraViewModel(ref));

final sanchayapatraSummaryListProvider =
    FutureProvider.autoDispose<SanchayapatraSummaryResponse>((ref) async {
  return ref.watch(viewModelProvider).getSanchayapatraSummaryResponseList();
});

final sanchayapatraCertificateDownlodProvider = FutureProvider.autoDispose
    .family<SanchayapatraDownloadResponse, Tuple2>((ref, args) async {
  return ref
      .watch(viewModelProvider)
      .getSanchayapatraDownloadResponse(args.item1, args.item2);
});

final existingSolvencyListProvider =
    FutureProvider.autoDispose<AccountTransactionResDOM>((ref) async {
  return ref.watch(viewModelProvider).getSolvencyCertHistory();
});

final getCurrencyProvider = FutureProvider.autoDispose
    .family<CurrencyResponseDom, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCurrency(arg);
});
