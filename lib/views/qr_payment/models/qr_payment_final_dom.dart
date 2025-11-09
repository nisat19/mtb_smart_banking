/*
 * Created on Tue Dec 03 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

//QR Payment Final Requst DOM
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class QrPaymentFinalReqDom {
  GlobalRequest? globalRequest;
  QrPaymentFinalReqData? data;
  String? serviceType;

  QrPaymentFinalReqDom({this.globalRequest, this.data, this.serviceType});

  QrPaymentFinalReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? QrPaymentFinalReqData.fromJson(json['Data'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class QrPaymentFinalReqData {
  String? beneficiaryName;
  String? transferAmount;
  String? uniqueIdentificationNo;
  String? paymentCurrency;
  String? clientId;
  String? paymentType;
  OTPServiceVerification? oTPServiceVerification;
  String? qRCodeId;
  String? merchantPan;
  String? retailerName;
  String? cardPin;
  String? instrname;
  String? merchantAddress;
  String? merchantData;
  String? secondaryId;
  String? senderData;
  String? senderRRN;
  String? cardMaskPan;
  String? terminalId;
  String? eMITenure;
  String? eMIAmount;
  String? eMIInterestRate;
  String? qRPayload;
  String? serviceType;

  QrPaymentFinalReqData(
      {this.beneficiaryName,
      this.transferAmount,
      this.uniqueIdentificationNo,
      this.paymentCurrency,
      this.clientId,
      this.paymentType,
      this.oTPServiceVerification,
      this.qRCodeId,
      this.merchantPan,
      this.retailerName,
      this.cardPin,
      this.instrname,
      this.merchantAddress,
      this.merchantData,
      this.secondaryId,
      this.senderData,
      this.senderRRN,
      this.cardMaskPan,
      this.terminalId,
      this.eMITenure,
      this.eMIAmount,
      this.eMIInterestRate,
      this.qRPayload,
      this.serviceType});

  QrPaymentFinalReqData.fromJson(Map<String, dynamic> json) {
    beneficiaryName = json['BeneficiaryName'];
    transferAmount = json['TransferAmount'];
    uniqueIdentificationNo = json['UniqueIdentificationNo'];
    paymentCurrency = json['PaymentCurrency'];
    clientId = json['ClientId'];
    paymentType = json['PaymentType'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
    qRCodeId = json['QRCodeId'];
    merchantPan = json['MerchantPan'];
    retailerName = json['RetailerName'];
    cardPin = json['CardPin'];
    instrname = json['Instrname'];
    merchantAddress = json['MerchantAddress'];
    merchantData = json['MerchantData'];
    secondaryId = json['SecondaryId'];
    senderData = json['SenderData'];
    senderRRN = json['SenderRRN'];
    cardMaskPan = json['CardMaskPan'];
    terminalId = json['TerminalId'];
    eMITenure = json['EMITenure'];
    eMIAmount = json['EMIAmount'];
    eMIInterestRate = json['EMIInterestRate'];
    qRPayload = json['QRPayload'];
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['BeneficiaryName'] = beneficiaryName;
    data['TransferAmount'] = transferAmount;
    data['UniqueIdentificationNo'] = uniqueIdentificationNo;
    data['PaymentCurrency'] = paymentCurrency;
    data['ClientId'] = clientId;
    data['PaymentType'] = paymentType;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    data['QRCodeId'] = qRCodeId;
    data['MerchantPan'] = merchantPan;
    data['RetailerName'] = retailerName;
    data['CardPin'] = cardPin;
    data['Instrname'] = instrname;
    data['MerchantAddress'] = merchantAddress;
    data['MerchantData'] = merchantData;
    data['SecondaryId'] = secondaryId;
    data['SenderData'] = senderData;
    data['SenderRRN'] = senderRRN;
    data['CardMaskPan'] = cardMaskPan;
    data['TerminalId'] = terminalId;
    data['EMITenure'] = eMITenure;
    data['EMIAmount'] = eMIAmount;
    data['EMIInterestRate'] = eMIInterestRate;
    data['QRPayload'] = qRPayload;
    data['ServiceType'] = serviceType;
    return data;
  }
}

//QR Payment Final Response
