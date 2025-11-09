import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/model/source_card_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/school_fees/model/card_balance_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:tuple/tuple.dart';

class SchoolFeesViewModel {
  final Ref ref;
  SchoolFeesViewModel(this.ref);

  Future<List<AccountData>> getAccountInfo(String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getAccountSummary(
        GlobalRequestServiceType(
            globalRequest: globalRequest, serviceType: await type.encrypted()));
    }

  Future<Tuple2<List<AccountInfoData>, String>> getTransferableAccounts(
      String type) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String encType = await AppHelper.getEncypted(type);
    SourceAccountReq accountReq = SourceAccountReq(
        globalRequest: result, data: SourceAccountData(prodType: encType));

    return ref.watch(apiServiceProvider).getTransferableAccounts(accountReq);
    }

  Future<Tuple2<List<SourceCardData>, String>> getTransferableCards(
      String type) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String encType = await AppHelper.getEncypted(type);
    SourceCardReq accountReq =
        SourceCardReq(globalRequest: result, serviceType: type);

    return ref.watch(apiServiceProvider).getTransferableCards(accountReq);
    }

  Future<CardBalanceResponse?> getCardBalance(String cardPAN) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    CardBalanceRequest reqModel = CardBalanceRequest(
        globalRequest: result, data: BalanceReqData(cardPAN: cardPAN));

    return ref.watch(apiServiceProvider).getCardBalance(reqModel);
    }

  Future<InstituteModel?> getInstituteList(String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    String encType = await AppHelper.getEncypted(type);
    InstituteReq req = InstituteReq(
        globalRequest: result, data: InstituteData(type: encType));
    return ref.watch(apiServiceProvider).getInstitues(req);
    }

  Future<InstituteDetailRes> getInstituteDetail(String id) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    InstituteDetailReq req = InstituteDetailReq(
        globalRequest: result, data: InstitudeIdData(instituteId: id));
    return ref.watch(apiServiceProvider).getInstituteDetail(req);
    }

  Future<FeesGetBillRes> getFeesGetBillInfo(
      Map<String, dynamic> data, String serviceType, bool isDynamic) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    FeesGetBillReq req = FeesGetBillReq(
        globalRequest: result, data: data, serviceType: serviceType);
    return ref.watch(apiServiceProvider).getFeesGetBill(req,isDynamic);
    }

  Future<SendOTPRes?> getFeesOTPInfo(SendOTPData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    SendOTPReq req = SendOTPReq(globalRequest: result, data: data);
    return ref.watch(apiServiceProvider).getFeesOTP(req);
  }

  Future<FeesPaymentRes?> getFeesGetPaymentInfo(
      Map<String, dynamic> data, String serviceType) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    FeesPaymentReq req = FeesPaymentReq(
        globalRequest: result, data: data, serviceType: serviceType);
    return ref.watch(apiServiceProvider).getFeesGetPayment(req);
  }

  Future<ReceiptDownloadRes?> getFeesReceiptDownloadInfo(
      ReceiptDownloadData data) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    ReceiptDownloadReq req =
        ReceiptDownloadReq(globalRequest: result, data: data);
    return ref.watch(apiServiceProvider).getFeesDownloadInvoice(req);
  }
}

final viewModelProvider = Provider((ref) => SchoolFeesViewModel(ref));

final feesViewCardsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<SourceCardData>, String>, AccountType>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableCards('utility_payment');
});

final feesViewAccountsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<AccountInfoData>, String>, AccountType>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableAccounts('SOURCE');
});

final feesCardBalanceProvider = FutureProvider.autoDispose
    .family<CardBalanceResponse?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardBalance(arg);
});

final institueListProvider = FutureProvider.autoDispose
    .family<InstituteModel?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getInstituteList(arg);
});

final institueDetailsProvider = FutureProvider.autoDispose
    .family<InstituteDetailRes, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getInstituteDetail(arg);
});

final feesGetBillProvider = FutureProvider.autoDispose
    .family<FeesGetBillRes, Tuple2<Map<String, dynamic>, String>>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getFeesGetBillInfo(arg.item1, arg.item2, false);
});

final formModuleProvider = FutureProvider.autoDispose
    .family<FeesGetBillRes, Tuple3<Map<String, dynamic>, String, bool>>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getFeesGetBillInfo(arg.item1, arg.item2, arg.item3);
});

final feesGetPaymentProvider = FutureProvider.autoDispose
    .family<FeesPaymentRes?, Tuple2<Map<String, dynamic>, String>>(
        (ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getFeesGetPaymentInfo(arg.item1, arg.item2);
});

final feesDownloadInvoiceProvider = FutureProvider.autoDispose
    .family<ReceiptDownloadRes?, ReceiptDownloadData>((ref, arg) async {
  return ref.watch(viewModelProvider).getFeesReceiptDownloadInfo(arg);
});

final feesGetOTPProvider = FutureProvider.autoDispose
    .family<SendOTPRes?, SendOTPData>((ref, arg) async {
  return ref.watch(viewModelProvider).getFeesOTPInfo(arg);
});
