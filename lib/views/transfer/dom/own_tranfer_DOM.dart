/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class OwnTransferRequestDOM {
  GlobalRequest? globalRequest;
  OwnTransferRequestData? data;
  String? serviceType;

  OwnTransferRequestDOM({
    this.globalRequest,
    this.data,
    this.serviceType,
  });

  factory OwnTransferRequestDOM.fromJson(Map<String, dynamic> json) =>
      OwnTransferRequestDOM(
        globalRequest: json["GlobalRequest"] == null
            ? null
            : GlobalRequest.fromJson(json["GlobalRequest"]),
        data: json["Data"] == null
            ? null
            : OwnTransferRequestData.fromJson(json["Data"]),
        serviceType: json["ServiceType"],
      );

  Map<String, dynamic> toJson() => {
        "GlobalRequest": globalRequest?.toJson(),
        "Data": data?.toJson(),
        "ServiceType": serviceType,
      };
}

class OwnTransferRequestData {
  String? beneficiaryId;
  String? beneficiaryName;
  String? beneficiaryNickName;
  bool? isSavedAsBeneficiary;
  String? drAccountNo;
  String? drAccountType;
  String? crAccountNo;
  String? crAccountType;
  String? transferAmount;
  String? serviceCharge;
  String? vat;
  String? remarks;
  String? currency;
  String? clientID;
  OTPServiceVerification? otpServiceVerification;

  OwnTransferRequestData(
      {this.beneficiaryId,
      this.beneficiaryName,
      this.beneficiaryNickName,
      this.isSavedAsBeneficiary,
      this.drAccountNo,
      this.drAccountType,
      this.crAccountNo,
      this.crAccountType,
      this.transferAmount,
      this.serviceCharge,
      this.vat,
      this.remarks,
      this.currency,
      this.otpServiceVerification,
      this.clientID});

  factory OwnTransferRequestData.fromJson(Map<String, dynamic> json) =>
      OwnTransferRequestData(
        beneficiaryId: json["BeneficiaryId"],
        beneficiaryName: json["BeneficiaryName"],
        beneficiaryNickName: json["BeneficiaryNickName"],
        isSavedAsBeneficiary: json["IsSavedAsBeneficiary"],
        drAccountNo: json["DrAccountNo"],
        drAccountType: json["DrAccountType"],
        crAccountNo: json["CrAccountNo"],
        crAccountType: json["CrAccountType"],
        transferAmount: json["TransferAmount"],
        serviceCharge: json["ServiceCharge"],
        vat: json["VAT"],
        remarks: json["Remarks"],
        currency: json["PaymentCurrency"],
        clientID: json["ClientId"],
        otpServiceVerification: json["OTPServiceVerification"] == null
            ? null
            : OTPServiceVerification.fromJson(json["OTPServiceVerification"]),
      );

  Map<String, dynamic> toJson() => {
        "BeneficiaryId": beneficiaryId,
        "BeneficiaryName": beneficiaryName,
        "BeneficiaryNickName": beneficiaryNickName,
        "IsSavedAsBeneficiary": isSavedAsBeneficiary,
        "DrAccountNo": drAccountNo,
        "DrAccountType": drAccountType,
        "CrAccountNo": crAccountNo,
        "CrAccountType": crAccountType,
        "TransferAmount": transferAmount,
        "ServiceCharge": serviceCharge,
        "VAT": vat,
        "Remarks": remarks,
        "PaymentCurrency": currency,
        "ClientId": clientID,
        "OTPServiceVerification": otpServiceVerification?.toJson(),
      };
}

class OwnTransferResponseDOM {
  GlobalResponse? globalResponse;
  OwnTransferResponseData? data;

  OwnTransferResponseDOM({
    this.globalResponse,
    this.data,
  });

  factory OwnTransferResponseDOM.fromJson(Map<String, dynamic> json) =>
      OwnTransferResponseDOM(
        globalResponse: json["GlobalResponse"] == null
            ? null
            : GlobalResponse.fromJson(json["GlobalResponse"]),
        data: json["Data"] == null
            ? null
            : OwnTransferResponseData.fromJson(json["Data"]),
      );

  Map<String, dynamic> toJson() => {
        "GlobalResponse": globalResponse?.toJson(),
        "Data": data?.toJson(),
      };
}

class OwnTransferResponseData {
  bool? isFtSuccess;
  bool? isAutoRefund;
  String? txnRefNo;
  String? issuerTxnId;
  String? cbsJournalNo;
  String? trxnId;

  OwnTransferResponseData({
    this.isFtSuccess,
    this.isAutoRefund,
    this.txnRefNo,
    this.issuerTxnId,
    this.cbsJournalNo,
    this.trxnId
  });

  factory OwnTransferResponseData.fromJson(Map<String, dynamic> json) =>
      OwnTransferResponseData(
        isFtSuccess: json["IsFTSuccess"],
        isAutoRefund: json["IsAutoRefund"],
        txnRefNo: json["TxnRefNo"],
        issuerTxnId: json["IssuerTxnId"],
        cbsJournalNo: json["CBSJournalNo"],
        trxnId: json["TransactionId"]
      );

  Map<String, dynamic> toJson() => {
        "IsFTSuccess": isFtSuccess,
        "IsAutoRefund": isAutoRefund,
        "TxnRefNo": txnRefNo,
        "IssuerTxnId": issuerTxnId,
        "CBSJournalNo": cbsJournalNo,
        "TransactionId": trxnId
      };
}
