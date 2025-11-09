/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Account Transaction Request DOm
class AccountTransactionReqDOM {
  AccountTransactionReqData? data;
  GlobalRequest? globalRequest;

  AccountTransactionReqDOM({this.data, this.globalRequest});

  AccountTransactionReqDOM.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? AccountTransactionReqData.fromJson(json['Data'])
        : null;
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

class AccountTransactionReqData {
  String? accountOrCardNo;
  String? fromDate;
  String? month;
  String? noOfTrx;
  String? statementType;
  String? toDate;
  String? year;

  AccountTransactionReqData(
      {this.accountOrCardNo,
      this.fromDate,
      this.month,
      this.noOfTrx,
      this.statementType,
      this.toDate,
      this.year});

  AccountTransactionReqData.fromJson(Map<String, dynamic> json) {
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

//Account Transaction Response DOM
class AccountTransactionResDOM {
  GlobalResponse? globalResponse;
  List<AccountTransactionResData>? data;

  AccountTransactionResDOM({this.globalResponse, this.data});

  AccountTransactionResDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <AccountTransactionResData>[];
      json['Data'].forEach((v) {
        data!.add(AccountTransactionResData.fromJson(v));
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

class AccountTransactionResData {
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
  String? icon;

  AccountTransactionResData(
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
      this.traceno,
      this.icon});

  AccountTransactionResData.fromJson(Map<String, dynamic> json) {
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
    icon = json['Icon'];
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
    data['Icon'] = icon;
    return data;
  }
}
