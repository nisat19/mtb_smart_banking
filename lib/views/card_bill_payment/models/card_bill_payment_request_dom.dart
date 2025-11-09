/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class CardBillPaymentRequestDom {
  GlobalRequest? globalRequest;
  CardBillPaymentRequestData? data;
  String? serviceType;

  CardBillPaymentRequestDom({this.globalRequest, this.data, this.serviceType});

  CardBillPaymentRequestDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardBillPaymentRequestData.fromJson(json['Data'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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

class CardBillPaymentRequestData {
  String? beneficiaryId;
  String? beneficiaryName;
  String? beneficiaryNickName;
  String? drAccountNo;
  String? drAccountType;
  String? crAccountNo;
  String? crAccountType;
  String? crAccountBankCode;
  String? crAccontBranchCode;
  String? crAccontRoutingNo;
  String? transferAmount;
  String? serviceCharge;
  String? vAT;
  String? remarks;
  String? paymentCurrency;
  String? beneficiaryBankCode;
  String? clientId;
  String? crAccountBankId;
  String? crAccountBranchId;
  String? beneficiaryType;
  bool? isSavedAsBeneficiary;
  OTPServiceVerification? oTPServiceVerification;

  CardBillPaymentRequestData(
      {this.beneficiaryId,
      this.beneficiaryName,
      this.beneficiaryNickName,
      this.drAccountNo,
      this.drAccountType,
      this.crAccountNo,
      this.crAccountType,
      this.crAccountBankCode,
      this.crAccontBranchCode,
      this.crAccontRoutingNo,
      this.transferAmount,
      this.serviceCharge,
      this.vAT,
      this.remarks,
      this.paymentCurrency,
      this.beneficiaryBankCode,
      this.clientId,
      this.crAccountBankId,
      this.crAccountBranchId,
      this.beneficiaryType,
      this.isSavedAsBeneficiary,
      this.oTPServiceVerification});

  CardBillPaymentRequestData.fromJson(Map<String, dynamic> json) {
    beneficiaryId = json['BeneficiaryId'];
    beneficiaryName = json['BeneficiaryName'];
    beneficiaryNickName = json['BeneficiaryNickName'];
    drAccountNo = json['DrAccountNo'];
    drAccountType = json['DrAccountType'];
    crAccountNo = json['CrAccountNo'];
    crAccountType = json['CrAccountType'];
    crAccountBankCode = json['CrAccountBankCode'];
    crAccontBranchCode = json['CrAccontBranchCode'];
    crAccontRoutingNo = json['CrAccontRoutingNo'];
    transferAmount = json['TransferAmount'];
    serviceCharge = json['ServiceCharge'];
    vAT = json['VAT'];
    remarks = json['Remarks'];
    paymentCurrency = json['PaymentCurrency'];
    beneficiaryBankCode = json['BeneficiaryBankCode'];
    clientId = json['ClientId'];
    crAccountBankId = json['CrAccountBankId'];
    crAccountBranchId = json['CrAccountBranchId'];
    beneficiaryType = json['BeneficiaryType'];
    isSavedAsBeneficiary = json['IsSavedAsBeneficiary'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficiaryName'] = beneficiaryName;
    data['BeneficiaryNickName'] = beneficiaryNickName;
    data['DrAccountNo'] = drAccountNo;
    data['DrAccountType'] = drAccountType;
    data['CrAccountNo'] = crAccountNo;
    data['CrAccountType'] = crAccountType;
    data['CrAccountBankCode'] = crAccountBankCode;
    data['CrAccontBranchCode'] = crAccontBranchCode;
    data['CrAccontRoutingNo'] = crAccontRoutingNo;
    data['TransferAmount'] = transferAmount;
    data['ServiceCharge'] = serviceCharge;
    data['VAT'] = vAT;
    data['Remarks'] = remarks;
    data['PaymentCurrency'] = paymentCurrency;
    data['BeneficiaryBankCode'] = beneficiaryBankCode;
    data['ClientId'] = clientId;
    data['CrAccountBankId'] = crAccountBankId;
    data['CrAccountBranchId'] = crAccountBranchId;
    data['BeneficiaryType'] = beneficiaryType;
    data['IsSavedAsBeneficiary'] = isSavedAsBeneficiary;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}
