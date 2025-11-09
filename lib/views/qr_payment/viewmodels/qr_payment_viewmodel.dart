/*
 * Created on Thu Nov 28 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_merchant_otp_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_status_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_parse_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payment_final_dom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:tuple/tuple.dart';

class QrPaymentViewmodel {
  final Ref ref;

  QrPaymentViewmodel(this.ref);

//Get QR Model from QR Payload
  Future<QrPayloadParseResDom> getQrParsedData(String payload) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    QrPayloadParseReqData reqData =
        QrPayloadParseReqData(payload: await payload.encrypted());

    QrPayloadParseReqDom reqDOM =
        QrPayloadParseReqDom(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).getQrPayloadParseDom(reqDOM);
  }

  //Get Merchant EMI Status
  Future<QrEmiStatusResDOM> getMerchantEMIStatus(
      String merchantId, String emiAmount) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');
    QrEmiStatusReqData reqData = QrEmiStatusReqData(
        merchantId: await merchantId.encrypted(),
        amount: await emiAmount.encrypted());

    QrEmiStatusReqDom reqDOM =
        QrEmiStatusReqDom(globalRequest: result, data: reqData);
    return ref.watch(apiServiceProvider).getQrMerchantEmiStatus(reqDOM);
  }

  //Merchant OTP Request
  Future<SendOTPRes> getMerchantOTP(QrEmiStatusResData data, bool isResentOtp,
      Tuple3<String,String,String> emi, String appsRefCode, String otpRefCode) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    final reqData = QrEmiMerchantOtpReqData(
        mobileNumber: await data.merchantMobile?.encrypted(),
        emailAddress: await data.merchantMobile?.encrypted(),
        purpose: await OTPPurposeTypeIdConstants.qrPaymentPurpose.encrypted(),
        oTPId: await OTPPurposeTypeIdConstants.qrPaymentOtpId
            .toString()
            .encrypted(),
        isResent: isResentOtp,
        merchantId: await data.merchantId?.encrypted(),
        merchantName: await data.merchantName?.encrypted(),
        appsReferenceCode: await appsRefCode.encrypted(),
        oTPReferenceCode: await otpRefCode.encrypted(),
        tenor: await emi.item1.encrypted(),
        tenorAmount: await emi.item2.encrypted(),
        totalAmount: await emi.item3.encrypted());

    final req = QrEmiMerchantOtpReqDom(globalRequest: result, data: reqData);

    return ref.watch(apiServiceProvider).getQrMerchantOTP(req);
  }

  //Final Call for QR Payment Execution
  Future<OwnTransferResponseDOM> getQrPaymentResponse(
      QrPayloadParseResData qrPayLoadDOM, OTPServiceVerification? otpData) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    final regData = QrPaymentFinalReqData(
        beneficiaryName: await qrPayLoadDOM.merchantName?.encrypted(),
        transferAmount: await qrPayLoadDOM.merchantAmount?.encrypted(),
        uniqueIdentificationNo:
            await AppHelper.getDeviceIdentifier(),
        paymentCurrency: await qrPayLoadDOM.currencyCode?.encrypted(),
        clientId: await qrPayLoadDOM.selectedCardClientId?.encrypted(),
        paymentType: await (qrPayLoadDOM.isEmi! ? 'EMI' : 'FULL').encrypted(),
        oTPServiceVerification: otpData,
        qRCodeId: await qrPayLoadDOM.merchantQrId?.encrypted(),
        merchantPan: await qrPayLoadDOM.selectedMerchantPan?.encrypted(),
        retailerName: await qrPayLoadDOM.merchantName?.encrypted(),
        cardPin: await qrPayLoadDOM.cardPIN?.encrypted(),
        instrname: await qrPayLoadDOM.merchantName?.encrypted(),
        merchantAddress: await qrPayLoadDOM.merchantAddress?.encrypted(),
        merchantData: await qrPayLoadDOM.merchantAddress?.encrypted(),
        senderData: await 'NA'.encrypted(),
        senderRRN: await 'NA'.encrypted(),
        secondaryId: await 'NA'.encrypted(),
        terminalId: await qrPayLoadDOM.terminalId?.encrypted(),
        eMITenure: await qrPayLoadDOM.emiTenor?.encrypted(),
        eMIAmount: await qrPayLoadDOM.emiInstallmentAmount?.encrypted(),
        eMIInterestRate: await qrPayLoadDOM.emiInterestRate?.encrypted(),
        cardMaskPan: qrPayLoadDOM.maskedCardNo,
        qRPayload: await qrPayLoadDOM.qrPayload?.encrypted(),
        serviceType: await 'QRPAYMENT'.encrypted());

    final req = QrPaymentFinalReqDom(
        globalRequest: result,
        data: regData,
        serviceType: await 'QRPAYMENT'.encrypted());

    return ref.watch(apiServiceProvider).getQRPaymentResponse(req);
  }
}

// View Model initialize
final viewModelProvider = Provider((ref) => QrPaymentViewmodel(ref));

final qrPayloadDomProvider = FutureProvider.autoDispose
    .family<QrPayloadParseResDom, String>((ref, arg) async {
  return ref.watch(viewModelProvider).getQrParsedData(arg);
});

//Merchant EMI Status Provider
final qrMerchantEmiStatusProvider = FutureProvider.autoDispose
    .family<QrEmiStatusResDOM, Tuple2<String, String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getMerchantEMIStatus(arg.item1, arg.item2);
});

//Merchant OTP Sent Provider
final qrMerchantOTPProvider = FutureProvider.autoDispose.family<
    SendOTPRes,
    Tuple5<QrEmiStatusResData, bool, Tuple3<String, String, String>, String,
        String>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getMerchantOTP(arg.item1, arg.item2, arg.item3, arg.item4, arg.item5);
});

//QR Payment Provider
final qrPaymentResponseProvider = FutureProvider.autoDispose.family<
    OwnTransferResponseDOM,
    Tuple2<QrPayloadParseResData, OTPServiceVerification?>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getQrPaymentResponse(arg.item1, arg.item2);
});
