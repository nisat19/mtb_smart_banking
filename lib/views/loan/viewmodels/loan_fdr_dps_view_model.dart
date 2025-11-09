// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/loan/dom/eligible_fdr_dps_account_response_dom.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_product_info.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_response_dom.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';

class LoanFdrDpsViewModel {
  Ref ref;
  LoanFdrDpsViewModel({
    required this.ref,
  });

//! Get FDR DPS List from service
  Future<EligibleFdrDpsAccountResponseDOM> getEligibleFdrDpsList(
      String type) async {
    final result =
        await AppHelper.platform.invokeMethod('getGlobalRequest', {'data': ''});

    if (result != null) {
      SourceAccountData data =
          SourceAccountData(prodType: await type.encrypted());
      SourceAccountReq requestData = SourceAccountReq(
          globalRequest: GlobalRequest.fromJson(json.decode(result)),
          data: data);

      return ref
          .watch(apiServiceProvider)
          .getEligibleFdrDpsAccountList(requestData);
    } else {
      return EligibleFdrDpsAccountResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load data"),
          data: null);
    }
  }

  //? Get FDR DPS Loan Product info
  Future<LoanProductInfoResponseDOM> getLoanProductInfo(String type) async {
    final result =
        await AppHelper.platform.invokeMethod('getGlobalRequest', {'data': ''});

    if (result != null) {
      SourceAccountData data =
          SourceAccountData(prodType: await type.encrypted());
      SourceAccountReq requestData = SourceAccountReq(
          globalRequest: GlobalRequest.fromJson(json.decode(result)),
          data: data);

      return ref.watch(apiServiceProvider).getLoanProductInfo(requestData);
    } else {
      return LoanProductInfoResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load data"),
          data: null);
    }
  }

  //? Final API Calling for Create Loan againts Loan FDR
  Future<LoanFdrDpsResponseDOM> getLoanFdrDpsResponse(
      LoanRequestData requestData) async {
    final result =
        await AppHelper.platform.invokeMethod('getGlobalRequest', {'data': ''});

    if (result != null) {
      LoanRequestData data = LoanRequestData(
        productType: await requestData.productType.toString().encrypted(),
        loanAmount: await requestData.loanAmount.toString().encrypted(),
        noOfInstallment: requestData.noOfInstallment,
        tenure: requestData.tenure,
        installmentAmount: await requestData.installmentAmount.toString().encrypted(),
        fundingAccounts: await requestData.fundingAccounts.toString().encrypted(),
        linkedAccount: await requestData.linkedAccount.toString().encrypted(),
        otpServiceVerification: requestData.otpServiceVerification
      );

      LoanRequestDOM requestDOM = LoanRequestDOM(
          globalRequest: GlobalRequest.fromJson(json.decode(result)),
          data: data);

      return ref
          .watch(apiServiceProvider)
          .getCreateLoanFdrDpsResponse(requestDOM);
    } else {
      return LoanFdrDpsResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed execute loan reguest"),
          data: null);
    }
  }
}

final viewModelProvider = Provider((ref) => LoanFdrDpsViewModel(ref: ref));

final getFdrDpsListProvider = FutureProvider.autoDispose.family
    <EligibleFdrDpsAccountResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getEligibleFdrDpsList(arg);
});

final getLoanProductInfoProvider = FutureProvider.autoDispose.family
    <LoanProductInfoResponseDOM, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getLoanProductInfo(arg);
});

final getLoanAgaintsFdrDps = FutureProvider.autoDispose.family
    <LoanFdrDpsResponseDOM, LoanRequestData>((ref, arg) async {
  return ref.watch(viewModelProvider).getLoanFdrDpsResponse(arg);
});
