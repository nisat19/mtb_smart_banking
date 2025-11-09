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
import 'package:mtb_smart_banking/views/card_bill_payment/models/card_bill_payment_request_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_beneficiary_response_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_details_req_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_details_res_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/usd_currency_rate_req_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/usd_currency_rate_res_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:tuple/tuple.dart';

class CardBillPaymentViewmodel {
  final Ref ref;

  CardBillPaymentViewmodel(this.ref);

  Future<CreditCardDetailsResDom> getCardRewardInfo(String cardPan) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    // String cardPanEnc = await cardPan.encrypted();
    final reqData = CreditCardDetailsReqData(
        cardPAN: cardPan, cardAccountNo: "", clientId: "");

    final reqDom =
        CreditCardDetailsReqDom(globalRequest: globalRequest, data: reqData);

    CreditCardDetailsResDom responseDOM =
        await ref.watch(apiServiceProvider).getCardDetailsBillPay(reqDom);
    return responseDOM;
  }

  //Get Currency Rate
  Future<UsdCurrencyRateResDom> getUsdCurrencyRate(String amount) async {
    final globalRequest = await AppHelper.getGlobalRequestModel(ref, '');

    final reqDom = UsdCurrencyRateReqDom(
        globalRequest: globalRequest, uSDAmount: await amount.encrypted());

    UsdCurrencyRateResDom responseDOM =
        await ref.watch(apiServiceProvider).getUsdRate(reqDom);
    return responseDOM;
  }

  //Final Api Call for Card Bill Payment
  Future<OwnTransferResponseDOM?> getCardBillPaymentResponse(
      Tuple2<CardBillPaymentRequestData, String> request) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    CardBillPaymentRequestDom req = CardBillPaymentRequestDom(
        globalRequest: result,
        data: CardBillPaymentRequestData(
            beneficiaryId:
                await request.item1.beneficiaryId.toString().encrypted(),
            beneficiaryName:
                await request.item1.beneficiaryName.toString().encrypted(),
            beneficiaryNickName:
                await request.item1.beneficiaryNickName.toString().encrypted(),
            isSavedAsBeneficiary: request.item1.isSavedAsBeneficiary,
            drAccountNo: await request.item1.drAccountNo.toString().encrypted(),
            drAccountType:
                await request.item1.drAccountType.toString().encrypted(),
            crAccountNo: await request.item1.crAccountNo.toString().encrypted(),
            crAccountType:
                await request.item1.crAccountType.toString().encrypted(),
            transferAmount:
                await request.item1.transferAmount.toString().encrypted(),
            vAT: await request.item1.vAT.toString().encrypted(),
            serviceCharge:
                await request.item1.serviceCharge.toString().encrypted(),
            remarks: await request.item1.remarks.toString().encrypted(),
            paymentCurrency:
                await request.item1.paymentCurrency.toString().encrypted(),
            clientId: await request.item1.clientId.toString().encrypted(),
            oTPServiceVerification: request.item1.oTPServiceVerification),
        serviceType: request.item2);
    return ref.watch(apiServiceProvider).getCardBillPaymentResponse(req);
  }

  //Get Credit Card Beneficiary List for bill pay
  Future<CreditCardBeneficiaryResponseDom?>
      getCreditCardBeneficiaryListResponse() async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    return ref.watch(apiServiceProvider).getCreditCardBeneficiryListResponse(result);
  }
}

final viewModelProvider = Provider((ref) => CardBillPaymentViewmodel(ref));

final cardDetailsProvider = FutureProvider.autoDispose
    .family<CreditCardDetailsResDom?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardRewardInfo(arg);
});

// Get Currency Rate Provider
final usdCurrencyRateProviderApiRes =
    FutureProvider.autoDispose.family<UsdCurrencyRateResDom?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getUsdCurrencyRate(arg);
});

//Final Api Request for Card Bill Payment
final ownCardBillPaymentResponseProvider = FutureProvider.autoDispose.family<
    OwnTransferResponseDOM?,
    Tuple2<CardBillPaymentRequestData, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).getCardBillPaymentResponse(arg);
});

//Get Credit Card Beneficiary List
final mtbOtherBankCreditCardBeneficiaryResponseProvider =
    FutureProvider<CreditCardBeneficiaryResponseDom?>((ref) async {
  return ref.watch(viewModelProvider).getCreditCardBeneficiaryListResponse();
});
