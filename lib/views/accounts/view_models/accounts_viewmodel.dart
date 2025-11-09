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
import 'package:mtb_smart_banking/views/accounts/models/account_details_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/add_account_models.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';
import 'package:tuple/tuple.dart';

class AccountsViewModel {
  final Ref ref;

  AccountsViewModel(this.ref);

  Future<List<AccountData>> getAccountSummary(String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getAccountSummary(
        GlobalRequestServiceType(
            globalRequest: globalRequest, serviceType: await type.encrypted()));
  }

  Future<AccountDetailsResDOM> getAccountDetails(String accNo) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    AccountDetailsReqData reqData =
        AccountDetailsReqData(accountNo: await accNo.encrypted());
    AccountDetailsReqDOM reqDOM =
        AccountDetailsReqDOM(globalRequest: globalRequest, data: reqData);
    return ref.watch(apiServiceProvider).getAccountDetails(reqDOM);
  }

  Future<DownloadReceiptResDOM> getReceiptDownload(
      DownloadReceiptReqData requestData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    DownloadReceiptReqData reqData = DownloadReceiptReqData(
        accountOrCardNo: await requestData.accountOrCardNo!.encrypted(),
        downloadType: await requestData.downloadType!.encrypted(),
        fromDate: await requestData.fromDate!.encrypted(),
        toDate: await requestData.toDate!.encrypted(),
        month: await requestData.month!.encrypted(),
        year: await requestData.year!.encrypted(),
        params: await requestData.params?.encrypted(),
        currency: await requestData.currency?.encrypted());
    DownloadReceiptReqDOM receiptReqDOM =
        DownloadReceiptReqDOM(globalRequest: globalRequest, data: reqData);
    return ref.watch(apiServiceProvider).getReceiptDownload(receiptReqDOM);
  }

  Future<AccountTransactionResDOM> getAccountTransactions(
      String accCardNo, String fromDate, String toDate) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    AccountTransactionReqData regData = AccountTransactionReqData(
        accountOrCardNo: await accCardNo.encrypted(),
        fromDate: await fromDate.encrypted(),
        toDate: await toDate.encrypted(),
        month: '',
        year: '',
        statementType: await 'Statement_Account'.encrypted(),
        noOfTrx: await '10'.encrypted());
    AccountTransactionReqDOM regDOM =
        AccountTransactionReqDOM(globalRequest: globalRequest, data: regData);
    return ref.watch(apiServiceProvider).getAccountTransaction(regDOM);
  }

  Future<CommonGlobalResponse> fetchAddAccountValidation(
      String accCardNo, String dateOfBirth) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    AddAccountValidationReqData regData = AddAccountValidationReqData(
        accountNo: await accCardNo.encrypted(),
        dateOfBirth: await dateOfBirth.encrypted());
    AddAccountValidationReq regDOM =
        AddAccountValidationReq(globalRequest: globalRequest, data: regData);
    return ref.watch(apiServiceProvider).getAddAccountValidation(regDOM);
  }

  Future<CommonGlobalResponse> fetchAddAccount(
      AddAccountReqData regData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    // AddAccountReqData regData = AddAccountReqData(
    //     accountNo: await accCardNo.encrypted(),
    //     dateOfBirth: await dateOfBirth.encrypted(),
    //     oTPServiceVerification: OTPServiceVerification(

    //     ));
    AddAccountReq regDOM =
        AddAccountReq(globalRequest: globalRequest, data: regData);
    return ref.watch(apiServiceProvider).getAddAccount(regDOM);
  }

  Future<UserProfileResult> getGetUserProfileResult() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref
        .watch(apiServiceProvider)
        .getGetUserProfileResult(commonGlobalRequest);
  }
}

final viewModelProvider = Provider((ref) => AccountsViewModel(ref));

final accountSummaryProvider = FutureProvider.autoDispose
    .family<List<AccountData>, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getAccountSummary(arg);
});

final accountDetailsProvider = FutureProvider.autoDispose
    .family<AccountDetailsResDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getAccountDetails(arg);
});

final downloadAdviceProvider = FutureProvider.autoDispose
    .family<DownloadReceiptResDOM, DownloadReceiptReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).getReceiptDownload(arg);
});
final accountTransactionProvider = FutureProvider.autoDispose
    .family<AccountTransactionResDOM, Tuple3<String, String, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getAccountTransactions(arg.item1, arg.item2, arg.item3);
});

final accountValidationProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .fetchAddAccountValidation(arg.item1, arg.item2);
});

final addAccountProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, AddAccountReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchAddAccount(arg);
});

final userProfileResultProvider =
    FutureProvider.autoDispose<UserProfileResult>((ref) async {
  return ref.watch(viewModelProvider).getGetUserProfileResult();
});
