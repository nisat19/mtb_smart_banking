import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardSummaryResponse {
  GlobalResponse? globalResponse;
  List<CardSummaryData>? data;

  CardSummaryResponse({this.globalResponse, this.data});

  CardSummaryResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CardSummaryData>[];
      json['Data'].forEach((v) {
        data!.add(CardSummaryData.fromJson(v));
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

class CardSummaryData {
  String? accountNumber;
  String? accountName;
  String? accountStatus;
  String? currentBalance;
  String? availableBalance;
  String? accountCurrency;
  String? accountType;
  String? accountModule;
  String? accountTypeCode;
  String? accountTypeSubCode;
  String? joitOrOwn;
  String? cardType;
  String? customerCode;
  String? cardAccountNum;
  String? maskedCard;
  String? statusFO;
  String? statusBO;
  String? productBin;
  bool? showBalance;
  String? cardVendor;

  CardSummaryData(
      {this.accountNumber,
      this.accountName,
      this.accountStatus,
      this.currentBalance,
      this.availableBalance,
      this.accountCurrency,
      this.accountType,
      this.accountModule,
      this.accountTypeCode,
      this.accountTypeSubCode,
      this.joitOrOwn,
      this.cardType,
      this.customerCode,
      this.cardAccountNum,
      this.maskedCard,
      this.statusFO,
      this.statusBO,
      this.productBin,
      this.showBalance = false,
      this.cardVendor});

  CardSummaryData.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    accountName = json['AccountName'];
    accountStatus = json['AccountStatus'];
    currentBalance = json['CurrentBalance'];
    availableBalance = json['AvailableBalance'];
    accountCurrency = json['AccountCurrency'];
    accountType = json['AccountType'];
    accountModule = json['AccountModule'];
    accountTypeCode = json['AccountTypeCode'];
    accountTypeSubCode = json['AccountTypeSubCode'];
    joitOrOwn = json['JoitOrOwn'];
    cardType = json['CardType'];
    customerCode = json['CustomerCode'];
    cardAccountNum = json['CardAccountNum'];
    maskedCard = json['MaskedCard'];
    statusFO = json['StatusFO'];
    statusBO = json['StatusBO'];
    productBin = json['ProductBin'];
    cardVendor = json['CardVendor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNumber'] = accountNumber;
    data['AccountName'] = accountName;
    data['AccountStatus'] = accountStatus;
    data['CurrentBalance'] = currentBalance;
    data['AvailableBalance'] = availableBalance;
    data['AccountCurrency'] = accountCurrency;
    data['AccountType'] = accountType;
    data['AccountModule'] = accountModule;
    data['AccountTypeCode'] = accountTypeCode;
    data['AccountTypeSubCode'] = accountTypeSubCode;
    data['JoitOrOwn'] = joitOrOwn;
    data['CardType'] = cardType;
    data['CustomerCode'] = customerCode;
    data['CardAccountNum'] = cardAccountNum;
    data['MaskedCard'] = maskedCard;
    data['StatusFO'] = statusFO;
    data['StatusBO'] = statusBO;
    data['ProductBin'] = productBin;
    data['CardVendor'] = cardVendor;
    return data;
  }
}

// Card Details
// Request

class CardDetailRequest {
  GlobalRequest? globalRequest;
  CardDetailRequestData? data;

  CardDetailRequest({this.globalRequest, this.data});

  CardDetailRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardDetailRequestData.fromJson(json['Data'])
        : null;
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

class CardDetailRequestData {
  String? cardPAN;
  String? cardAccountNo;

  CardDetailRequestData({this.cardPAN, this.cardAccountNo});

  CardDetailRequestData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
    cardAccountNo = json['CardAccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardPAN;
    data['CardAccountNo'] = cardAccountNo;
    return data;
  }
}

// Response
class CreditCardDetailResponse {
  GlobalResponse? globalResponse;
  CreditCardDetailData? data;

  CreditCardDetailResponse({this.globalResponse, this.data});

  CreditCardDetailResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? CreditCardDetailData.fromJson(json['Data'])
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

class CreditCardDetailData {
  String? currency;
  String? cardLimitAmount;
  String? availableAmount;
  CardBDTDetail? cardBDTDetail;
  CardBDTDetail? cardUSDDeatil;
  TransactionLimit? transactionLimit;

  CreditCardDetailData(
      {this.currency,
      this.cardLimitAmount,
      this.availableAmount,
      this.cardBDTDetail,
      this.cardUSDDeatil,
      this.transactionLimit});

  CreditCardDetailData.fromJson(Map<String, dynamic> json) {
    currency = json['Currency'];
    cardLimitAmount = json['CardLimitAmount'];
    availableAmount = json['AvailableAmount'];
    cardBDTDetail = json['CardBDTDetail'] != null
        ? CardBDTDetail.fromJson(json['CardBDTDetail'])
        : null;
    cardUSDDeatil = json['CardUSDDeatil'] != null
        ? CardBDTDetail.fromJson(json['CardUSDDeatil'])
        : null;
    transactionLimit = json['TransactionLimit'] != null
        ? TransactionLimit.fromJson(json['TransactionLimit'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Currency'] = currency;
    data['CardLimitAmount'] = cardLimitAmount;
    data['AvailableAmount'] = availableAmount;
    if (cardBDTDetail != null) {
      data['CardBDTDetail'] = cardBDTDetail!.toJson();
    }
    if (cardUSDDeatil != null) {
      data['CardUSDDeatil'] = cardUSDDeatil!.toJson();
    }
    if (transactionLimit != null) {
      data['TransactionLimit'] = transactionLimit!.toJson();
    }
    return data;
  }
}

class CardBDTDetail {
  String? limitAmount;
  String? availableAmount;
  String? outstandingAmount;
  String? statementOutsandingAmount;
  String? minDueAmount;
  String? statementDate;
  String? dueDate;

  CardBDTDetail(
      {this.limitAmount,
      this.availableAmount,
      this.outstandingAmount,
      this.statementOutsandingAmount,
      this.minDueAmount,
      this.statementDate,
      this.dueDate});

  CardBDTDetail.fromJson(Map<String, dynamic> json) {
    limitAmount = json['LimitAmount'];
    availableAmount = json['AvailableAmount'];
    outstandingAmount = json['OutstandingAmount'];
    statementOutsandingAmount = json['StatementOutsandingAmount'];
    minDueAmount = json['MinDueAmount'];
    statementDate = json['StatementDate'];
    dueDate = json['DueDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['LimitAmount'] = limitAmount;
    data['AvailableAmount'] = availableAmount;
    data['OutstandingAmount'] = outstandingAmount;
    data['StatementOutsandingAmount'] = statementOutsandingAmount;
    data['MinDueAmount'] = minDueAmount;
    data['StatementDate'] = statementDate;
    data['DueDate'] = dueDate;
    return data;
  }
}

class TransactionLimit {
  International? international;
  International? pos;

  TransactionLimit({this.international, this.pos});

  TransactionLimit.fromJson(Map<String, dynamic> json) {
    international = json['International'] != null
        ? International.fromJson(json['International'])
        : null;
    pos = json['Pos'] != null ? International.fromJson(json['Pos']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (international != null) {
      data['International'] = international!.toJson();
    }
    if (pos != null) {
      data['Pos'] = pos!.toJson();
    }
    return data;
  }
}

class International {
  String? transactionStatus;
  String? ecommerceStatus;
  String? contactlessStatus;
  String? dailyNoOfTxnCurrent;
  String? dailyNoOfTxnMax;
  String? dailyTxnAmountCurrent;
  String? dailyTxnAmountMax;
  String? perTxnAmountCurrent;
  String? perTxnAmountMax;
  String? note;
  String? tQCurrent;
  String? tQMax;

  International(
      {this.transactionStatus,
      this.ecommerceStatus,
      this.contactlessStatus,
      this.dailyNoOfTxnCurrent,
      this.dailyNoOfTxnMax,
      this.dailyTxnAmountCurrent,
      this.dailyTxnAmountMax,
      this.perTxnAmountCurrent,
      this.perTxnAmountMax,
      this.note,
      this.tQCurrent,
      this.tQMax});

  International.fromJson(Map<String, dynamic> json) {
    transactionStatus = json['TransactionStatus'];
    ecommerceStatus = json['EcommerceStatus'];
    contactlessStatus = json['ContactlessStatus'];
    dailyNoOfTxnCurrent = json['DailyNoOfTxnCurrent'];
    dailyNoOfTxnMax = json['DailyNoOfTxnMax'];
    dailyTxnAmountCurrent = json['DailyTxnAmountCurrent'];
    dailyTxnAmountMax = json['DailyTxnAmountMax'];
    perTxnAmountCurrent = json['PerTxnAmountCurrent'];
    perTxnAmountMax = json['PerTxnAmountMax'];
    note = json['Note'];
    tQCurrent = json['TQCurrent'];
    tQMax = json['TQMax'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TransactionStatus'] = transactionStatus;
    data['EcommerceStatus'] = ecommerceStatus;
    data['ContactlessStatus'] = contactlessStatus;
    data['DailyNoOfTxnCurrent'] = dailyNoOfTxnCurrent;
    data['DailyNoOfTxnMax'] = dailyNoOfTxnMax;
    data['DailyTxnAmountCurrent'] = dailyTxnAmountCurrent;
    data['DailyTxnAmountMax'] = dailyTxnAmountMax;
    data['PerTxnAmountCurrent'] = perTxnAmountCurrent;
    data['PerTxnAmountMax'] = perTxnAmountMax;
    data['Note'] = note;
    data['TQCurrent'] = tQCurrent;
    data['TQMax'] = tQMax;
    return data;
  }
}

// Card Statement
// Request
class CardStatementRequest {
  CardStatementData? data;
  GlobalRequest? globalRequest;

  CardStatementRequest({this.data, this.globalRequest});

  CardStatementRequest.fromJson(Map<String, dynamic> json) {
    data =
        json['Data'] != null ? CardStatementData.fromJson(json['Data']) : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class CardStatementData {
  String? accountOrCardNo;
  String? fromDate;
  String? month;
  String? noOfTrx;
  String? statementType;
  String? toDate;
  String? year;

  CardStatementData(
      {this.accountOrCardNo,
      this.fromDate,
      this.month,
      this.noOfTrx,
      this.statementType,
      this.toDate,
      this.year});

  CardStatementData.fromJson(Map<String, dynamic> json) {
    accountOrCardNo = json['AccountOrCardNo'];
    fromDate = json['FromDate'];
    month = json['Month'];
    noOfTrx = json['NoOfTrx'];
    statementType = json['StatementType'];
    toDate = json['ToDate'];
    year = json['Year'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountOrCardNo'] = accountOrCardNo;
    data['FromDate'] = fromDate;
    data['Month'] = month;
    data['NoOfTrx'] = noOfTrx;
    data['StatementType'] = statementType;
    data['ToDate'] = toDate;
    data['Year'] = year;
    return data;
  }
}

// Response
class CardStatementResponse {
  GlobalResponse? globalResponse;
  List<CardStatData>? data;

  CardStatementResponse({this.globalResponse, this.data});

  CardStatementResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CardStatData>[];
      json['Data'].forEach((v) {
        data!.add(CardStatData.fromJson(v));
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

class CardStatData {
  String? cardSerialNo;
  String? isPrimaryCard;
  String? product;
  String? transactionDate;
  String? transactionType;
  String? description;
  String? amount;
  String? currency;
  String? narration;
  String? withdrawl;
  String? deposit;
  String? balance;
  String? traceno;

  CardStatData(
      {this.cardSerialNo,
      this.isPrimaryCard,
      this.product,
      this.transactionDate,
      this.transactionType,
      this.description,
      this.amount,
      this.currency,
      this.narration,
      this.withdrawl,
      this.deposit,
      this.balance,
      this.traceno});

  CardStatData.fromJson(Map<String, dynamic> json) {
    cardSerialNo = json['CardSerialNo'];
    isPrimaryCard = json['IsPrimaryCard'];
    product = json['Product'];
    transactionDate = json['TransactionDate'];
    transactionType = json['TransactionType'];
    description = json['Description'];
    amount = json['Amount'];
    currency = json['Currency'];
    narration = json['Narration'];
    withdrawl = json['Withdrawl'];
    deposit = json['Deposit'];
    balance = json['Balance'];
    traceno = json['Traceno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardSerialNo'] = cardSerialNo;
    data['IsPrimaryCard'] = isPrimaryCard;
    data['Product'] = product;
    data['TransactionDate'] = transactionDate;
    data['TransactionType'] = transactionType;
    data['Description'] = description;
    data['Amount'] = amount;
    data['Currency'] = currency;
    data['Narration'] = narration;
    data['Withdrawl'] = withdrawl;
    data['Deposit'] = deposit;
    data['Balance'] = balance;
    data['Traceno'] = traceno;
    return data;
  }
}

// Available Cards

class AvailableCardResp {
  GlobalResponse? globalResponse;
  List<AvailableCardData>? data;

  AvailableCardResp({this.globalResponse, this.data});

  AvailableCardResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <AvailableCardData>[];
      json['Data'].forEach((v) {
        data!.add(AvailableCardData.fromJson(v));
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

class AvailableCardData {
  String? nameOnCard;
  String? cardAccount;
  String? cardProduct;
  String? availableBalance;
  String? outStanding;
  String? cardPan;
  String? maskedPan;
  String? status;
  String? cardType;
  String? cardVendor;
  String? clientId;
  String? cardProductBin;
  String? prefix;
  String? dob;

  AvailableCardData(
      {this.nameOnCard,
      this.cardAccount,
      this.cardProduct,
      this.availableBalance,
      this.outStanding,
      this.cardPan,
      this.maskedPan,
      this.status,
      this.cardType,
      this.cardVendor,
      this.clientId,
      this.cardProductBin,
      this.prefix,
      this.dob});

  AvailableCardData.fromJson(Map<String, dynamic> json) {
    nameOnCard = json['NameOnCard'];
    cardAccount = json['CardAccount'];
    cardProduct = json['CardProduct'];
    availableBalance = json['AvailableBalance'];
    outStanding = json['OutStanding'];
    cardPan = json['CardPan'];
    maskedPan = json['MaskedPan'];
    status = json['Status'];
    cardType = json['CardType'];
    cardVendor = json['CardVendor'];
    clientId = json['ClientId'];
    cardProductBin = json['CardProductBin'];
    prefix = json['Prefix'];
    dob = json['Dob'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['NameOnCard'] = nameOnCard;
    data['CardAccount'] = cardAccount;
    data['CardProduct'] = cardProduct;
    data['AvailableBalance'] = availableBalance;
    data['OutStanding'] = outStanding;
    data['CardPan'] = cardPan;
    data['MaskedPan'] = maskedPan;
    data['Status'] = status;
    data['CardType'] = cardType;
    data['CardVendor'] = cardVendor;
    data['ClientId'] = clientId;
    data['CardProductBin'] = cardProductBin;
    data['Prefix'] = prefix;
    data['Dob'] = dob;
    return data;
  }
}

// Add card
class AddSelfCardReq {
  GlobalRequest? globalRequest;
  AddSelfCardData? data;

  AddSelfCardReq({this.globalRequest, this.data});

  AddSelfCardReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? AddSelfCardData.fromJson(json['Data']) : null;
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

class AddSelfCardData {
  String? cardPAN;
  String? clientId;
  OTPServiceVerification? oTPServiceVerification;

  AddSelfCardData({this.cardPAN, this.clientId, this.oTPServiceVerification});

  AddSelfCardData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
    clientId = json['ClientId'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardPAN;
    data['ClientId'] = clientId;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class RefreshModel extends ChangeNotifier {
  final rnd = Random();
  int? _dice1;

  int? get dice1 => _dice1;

  void roll() {
    _dice1 = rnd.nextInt(6) + 1;
    notifyListeners();
  }
}

