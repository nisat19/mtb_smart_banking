/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';


//? Request DOM for get Transfer/Payment History
class HistoryRequestDOM {
  GlobalRequest? globalRequest;
  HistoryRequestData? data;

  HistoryRequestDOM({this.globalRequest, this.data});

  HistoryRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? HistoryRequestData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class HistoryRequestData {
  String? dateFrom;
  String? dateTo;
  String? mFSTypeId;
  String? historyFor;

  HistoryRequestData({this.dateFrom, this.dateTo, this.mFSTypeId, this.historyFor});

  HistoryRequestData.fromJson(Map<String, dynamic> json) {
    dateFrom = json['DateFrom'];
    dateTo = json['DateTo'];
    mFSTypeId = json['MFSTypeId'];
    historyFor = json['HistoryFor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DateFrom'] = dateFrom;
    data['DateTo'] = dateTo;
    data['MFSTypeId'] = mFSTypeId;
    data['HistoryFor'] = historyFor;
    return data;
  }
}


//?Response DOM for Getting Transfer/Payment History

class HistoryResponseDOM {
  GlobalResponse? globalResponse;
  List<HistoryResponseData>? data;

  HistoryResponseDOM({this.globalResponse, this.data});

  HistoryResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <HistoryResponseData>[];
      json['Data'].forEach((v) {
        data!.add(HistoryResponseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class HistoryResponseData {
  String? referenceNo;
  String? drAccountNo;
  String? crAccountNo;
  String? benficiaryName;
  String? districtName;
  String? bankId;
  String? bankCode;
  String? bankName;
  String? branchName;
  String? routingNo;
  String? amount;
  String? transactionDate;
  String? transactionStatus;
  String? userId;
  String? beneficiaryType;
  String? benficiaryNickName;
  String? transactionId;
  String? historyFor;
  String? beneficiaryId;
  String? beneficiaryTypeId;
  String? beneficiaryEmail;
  String? beneficiaryNationalId;
  String? mFSAccountNo;
  String? serviceCharge;
  String? totalAmount;
  String? transactionType;
  String? cBSTransactionCodeDr;
  String? txnChannelId;
  String? txnReason;
  String? mFSTypeId;
  String? beneficiaryMobile;
  String? benBankType;
  String? pinVerificationID;
  String? debitName;
  String? productName;
  String? clientId;
  String? cardAccountNo;
  String? gLAccountNo;
  String? bDTAmount;
  String? uSDAmount;
  String? exchangeJournalNo;
  String? exchangeLogId;
  String? exchangeReposneMessage;
  String? paymnetCurrency;
  String? transactionCurrency;
  String? remark;
  String? responseMessage;
  String? responseJournalNo;
  String? errorMessage;
  String? errorCode;
  String? logId;
  String? isPaymentSuccessful;
  String? iD;
  String? mFSConverstionNo;

  HistoryResponseData(
      {this.referenceNo,
      this.drAccountNo,
      this.crAccountNo,
      this.benficiaryName,
      this.districtName,
      this.bankId,
      this.bankCode,
      this.bankName,
      this.branchName,
      this.routingNo,
      this.amount,
      this.transactionDate,
      this.transactionStatus,
      this.userId,
      this.beneficiaryType,
      this.benficiaryNickName,
      this.transactionId,
      this.historyFor,
      this.beneficiaryId,
      this.beneficiaryTypeId,
      this.beneficiaryEmail,
      this.beneficiaryNationalId,
      this.mFSAccountNo,
      this.serviceCharge,
      this.totalAmount,
      this.transactionType,
      this.cBSTransactionCodeDr,
      this.txnChannelId,
      this.txnReason,
      this.mFSTypeId,
      this.beneficiaryMobile,
      this.benBankType,
      this.pinVerificationID,
      this.debitName,
      this.productName,
      this.clientId,
      this.cardAccountNo,
      this.gLAccountNo,
      this.bDTAmount,
      this.uSDAmount,
      this.exchangeJournalNo,
      this.exchangeLogId,
      this.exchangeReposneMessage,
      this.paymnetCurrency,
      this.transactionCurrency,
      this.remark,
      this.responseMessage,
      this.responseJournalNo,
      this.errorMessage,
      this.errorCode,
      this.logId,
      this.isPaymentSuccessful,
      this.iD,
      this.mFSConverstionNo});

  HistoryResponseData.fromJson(Map<String, dynamic> json) {
    referenceNo = json['ReferenceNo'];
    drAccountNo = json['DrAccountNo'];
    crAccountNo = json['CrAccountNo'];
    benficiaryName = json['BenficiaryName'];
    districtName = json['DistrictName'];
    bankId = json['BankId'];
    bankCode = json['BankCode'];
    bankName = json['BankName'];
    branchName = json['BranchName'];
    routingNo = json['RoutingNo'];
    amount = json['Amount'];
    transactionDate = json['TransactionDate'];
    transactionStatus = json['TransactionStatus'];
    userId = json['UserId'];
    beneficiaryType = json['BeneficiaryType'];
    benficiaryNickName = json['BenficiaryNickName'];
    transactionId = json['TransactionId'];
    historyFor = json['HistoryFor'];
    beneficiaryId = json['BeneficiaryId'];
    beneficiaryTypeId = json['BeneficiaryTypeId'];
    beneficiaryEmail = json['BeneficiaryEmail'];
    beneficiaryNationalId = json['BeneficiaryNationalId'];
    mFSAccountNo = json['MFSAccountNo'];
    serviceCharge = json['ServiceCharge'];
    totalAmount = json['TotalAmount'];
    transactionType = json['TransactionType'];
    cBSTransactionCodeDr = json['CBSTransactionCodeDr'];
    txnChannelId = json['TxnChannelId'];
    txnReason = json['TxnReason'];
    mFSTypeId = json['MFSTypeId'];
    beneficiaryMobile = json['BeneficiaryMobile'];
    benBankType = json['BenBankType'];
    pinVerificationID = json['PinVerificationID'];
    debitName = json['DebitName'];
    productName = json['ProductName'];
    clientId = json['ClientId'];
    cardAccountNo = json['CardAccountNo'];
    gLAccountNo = json['GLAccountNo'];
    bDTAmount = json['BDTAmount'];
    uSDAmount = json['USDAmount'];
    exchangeJournalNo = json['ExchangeJournalNo'];
    exchangeLogId = json['ExchangeLogId'];
    exchangeReposneMessage = json['ExchangeReposneMessage'];
    paymnetCurrency = json['PaymnetCurrency'];
    transactionCurrency = json['TransactionCurrency'];
    remark = json['Remark'];
    responseMessage = json['ResponseMessage'];
    responseJournalNo = json['ResponseJournalNo'];
    errorMessage = json['ErrorMessage'];
    errorCode = json['ErrorCode'];
    logId = json['LogId'];
    isPaymentSuccessful = json['IsPaymentSuccessful'];
    iD = json['ID'];
    mFSConverstionNo = json['MFSConverstionNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ReferenceNo'] = referenceNo;
    data['DrAccountNo'] = drAccountNo;
    data['CrAccountNo'] = crAccountNo;
    data['BenficiaryName'] = benficiaryName;
    data['DistrictName'] = districtName;
    data['BankId'] = bankId;
    data['BankCode'] = bankCode;
    data['BankName'] = bankName;
    data['BranchName'] = branchName;
    data['RoutingNo'] = routingNo;
    data['Amount'] = amount;
    data['TransactionDate'] = transactionDate;
    data['TransactionStatus'] = transactionStatus;
    data['UserId'] = userId;
    data['BeneficiaryType'] = beneficiaryType;
    data['BenficiaryNickName'] = benficiaryNickName;
    data['TransactionId'] = transactionId;
    data['HistoryFor'] = historyFor;
    data['BeneficiaryId'] = beneficiaryId;
    data['BeneficiaryTypeId'] = beneficiaryTypeId;
    data['BeneficiaryEmail'] = beneficiaryEmail;
    data['BeneficiaryNationalId'] = beneficiaryNationalId;
    data['MFSAccountNo'] = mFSAccountNo;
    data['ServiceCharge'] = serviceCharge;
    data['TotalAmount'] = totalAmount;
    data['TransactionType'] = transactionType;
    data['CBSTransactionCodeDr'] = cBSTransactionCodeDr;
    data['TxnChannelId'] = txnChannelId;
    data['TxnReason'] = txnReason;
    data['MFSTypeId'] = mFSTypeId;
    data['BeneficiaryMobile'] = beneficiaryMobile;
    data['BenBankType'] = benBankType;
    data['PinVerificationID'] = pinVerificationID;
    data['DebitName'] = debitName;
    data['ProductName'] = productName;
    data['ClientId'] = clientId;
    data['CardAccountNo'] = cardAccountNo;
    data['GLAccountNo'] = gLAccountNo;
    data['BDTAmount'] = bDTAmount;
    data['USDAmount'] = uSDAmount;
    data['ExchangeJournalNo'] = exchangeJournalNo;
    data['ExchangeLogId'] = exchangeLogId;
    data['ExchangeReposneMessage'] = exchangeReposneMessage;
    data['PaymnetCurrency'] = paymnetCurrency;
    data['TransactionCurrency'] = transactionCurrency;
    data['Remark'] = remark;
    data['ResponseMessage'] = responseMessage;
    data['ResponseJournalNo'] = responseJournalNo;
    data['ErrorMessage'] = errorMessage;
    data['ErrorCode'] = errorCode;
    data['LogId'] = logId;
    data['IsPaymentSuccessful'] = isPaymentSuccessful;
    data['ID'] = iD;
    data['MFSConverstionNo'] = mFSConverstionNo;
    return data;
  }
}