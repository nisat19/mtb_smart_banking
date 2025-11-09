/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//?Other bank account transfer dom
class OtherBankTransferRequestDOM {
  String? serviceType;
  GlobalRequest? globalRequest;
  OtherBankTransferRequestData? data;

  OtherBankTransferRequestDOM(
      {this.serviceType, this.globalRequest, this.data});

  OtherBankTransferRequestDOM.fromJson(Map<String, dynamic> json) {
    serviceType = json['ServiceType'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? OtherBankTransferRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ServiceType'] = serviceType;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class OtherBankTransferRequestData {
  String? clientId;
  String? crAccountNo;
  String? transferAmount;
  String? crAccountBranchId;
  String? beneficiaryId;
  String? remarks;
  String? email;
  String? beneficiaryNickName;
  String? paymentCurrency;
  String? drAccountType;
  String? operatorId;
  String? vAT;
  String? crAccountBankId;
  String? beneficiaryName;
  OTPServiceVerification? oTPServiceVerification;
  String? crAccountType;
  String? crAccontBranchCode;
  String? crAccountBankCode;
  String? drAccountNo;
  String? serviceCharge;
  String? connectionType;
  bool? isSavedAsBeneficiary;
  String? crAccontRoutingNo;
  String? mobileNo;
  String? beneficiaryBankCode;

  OtherBankTransferRequestData(
      {this.clientId,
      this.crAccountNo,
      this.transferAmount,
      this.crAccountBranchId,
      this.beneficiaryId,
      this.remarks,
      this.email,
      this.beneficiaryNickName,
      this.paymentCurrency,
      this.drAccountType,
      this.operatorId,
      this.vAT,
      this.crAccountBankId,
      this.beneficiaryName,
      this.oTPServiceVerification,
      this.crAccountType,
      this.crAccontBranchCode,
      this.crAccountBankCode,
      this.drAccountNo,
      this.serviceCharge,
      this.connectionType,
      this.isSavedAsBeneficiary,
      this.crAccontRoutingNo,
      this.mobileNo,
      this.beneficiaryBankCode});

  OtherBankTransferRequestData.fromJson(Map<String, dynamic> json) {
    clientId = json['ClientId'];
    crAccountNo = json['CrAccountNo'];
    transferAmount = json['TransferAmount'];
    crAccountBranchId = json['CrAccountBranchId'];
    beneficiaryId = json['BeneficiaryId'];
    remarks = json['Remarks'];
    email = json['Email'];
    beneficiaryNickName = json['BeneficiaryNickName'];
    paymentCurrency = json['PaymentCurrency'];
    drAccountType = json['DrAccountType'];
    operatorId = json['OperatorId'];
    vAT = json['VAT'];
    crAccountBankId = json['CrAccountBankId'];
    beneficiaryName = json['BeneficiaryName'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
    crAccountType = json['CrAccountType'];
    crAccontBranchCode = json['CrAccontBranchCode'];
    crAccountBankCode = json['CrAccountBankCode'];
    drAccountNo = json['DrAccountNo'];
    serviceCharge = json['ServiceCharge'];
    connectionType = json['ConnectionType'];
    crAccontRoutingNo = json['CrAccontRoutingNo'];
    mobileNo = json['MobileNo'];
    beneficiaryBankCode = json['BeneficiaryBankCode'];
    isSavedAsBeneficiary = json['IsSavedAsBeneficiary'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ClientId'] = clientId;
    data['CrAccountNo'] = crAccountNo;
    data['TransferAmount'] = transferAmount;
    data['CrAccountBranchId'] = crAccountBranchId;
    data['BeneficiaryId'] = beneficiaryId;
    data['Remarks'] = remarks;
    data['Email'] = email;
    data['BeneficiaryNickName'] = beneficiaryNickName;
    data['PaymentCurrency'] = paymentCurrency;
    data['DrAccountType'] = drAccountType;
    data['OperatorId'] = operatorId;
    data['VAT'] = vAT;
    data['CrAccountBankId'] = crAccountBankId;
    data['BeneficiaryName'] = beneficiaryName;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    data['CrAccountType'] = crAccountType;
    data['CrAccontBranchCode'] = crAccontBranchCode;
    data['CrAccountBankCode'] = crAccountBankCode;
    data['DrAccountNo'] = drAccountNo;
    data['ServiceCharge'] = serviceCharge;
    data['ConnectionType'] = connectionType;
    data['IsSavedAsBeneficiary'] = isSavedAsBeneficiary;
    data['CrAccontRoutingNo'] = crAccontRoutingNo;
    data['MobileNo'] = mobileNo;
    data['BeneficiaryBankCode'] = beneficiaryBankCode;
    return data;
  }
}

//?--------------Other Bank Account Transfer Response DOM----------------------
//Response DOM
class OtherBankTransferResponseDOM {
  GlobalResponse? globalResponse;
  OtherBankTransferResponseData? data;

  OtherBankTransferResponseDOM({this.globalResponse, this.data});

  OtherBankTransferResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? OtherBankTransferResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

//Response Data
class OtherBankTransferResponseData {
  bool? isFTSuccess;
  bool? isAutoRefund;
  String? txnRefNo;
  String? issuerTxnId;
  String? cBSJournalNo;
  String? destinationName;
  String? destinationAccount;
  String? transactionReference;
  String? transactionAmountUSD;
  String? transactionAmountBDT;
  String? transactionId;

  OtherBankTransferResponseData(
      {this.isFTSuccess,
      this.isAutoRefund,
      this.txnRefNo,
      this.issuerTxnId,
      this.cBSJournalNo,
      this.destinationName,
      this.destinationAccount,
      this.transactionReference,
      this.transactionAmountUSD,
      this.transactionAmountBDT,
      this.transactionId});

  OtherBankTransferResponseData.fromJson(Map<String, dynamic> json) {
    isFTSuccess = json['IsFTSuccess'];
    isAutoRefund = json['IsAutoRefund'];
    txnRefNo = json['TxnRefNo'];
    issuerTxnId = json['IssuerTxnId'];
    cBSJournalNo = json['CBSJournalNo'];
    destinationName = json['DestinationName'];
    destinationAccount = json['DestinationAccount'];
    transactionReference = json['TransactionReference'];
    transactionAmountUSD = json['TransactionAmountUSD'];
    transactionAmountBDT = json['TransactionAmountBDT'];
    transactionId = json['TransactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsFTSuccess'] = isFTSuccess;
    data['IsAutoRefund'] = isAutoRefund;
    data['TxnRefNo'] = txnRefNo;
    data['IssuerTxnId'] = issuerTxnId;
    data['CBSJournalNo'] = cBSJournalNo;
    data['DestinationName'] = destinationName;
    data['DestinationAccount'] = destinationAccount;
    data['TransactionReference'] = transactionReference;
    data['TransactionAmountUSD'] = transactionAmountUSD;
    data['TransactionAmountBDT'] = transactionAmountBDT;
    data['TransactionId'] = transactionId;
    return data;
  }
}
