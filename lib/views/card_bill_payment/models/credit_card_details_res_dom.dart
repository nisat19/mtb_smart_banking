/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CreditCardDetailsResDom {
  GlobalResponse? globalResponse;
  List<CreditCardDetailsResData>? data;

  CreditCardDetailsResDom({this.globalResponse, this.data});

  CreditCardDetailsResDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CreditCardDetailsResData>[];
      json['Data'].forEach((v) {
        data!.add(CreditCardDetailsResData.fromJson(v));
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

class CreditCardDetailsResData {
  String? cardAccountNumber;
  String? limitAmount;
  String? availableAmount;
  String? outstandingAmount;
  String? statementOutsandingAmount;
  String? minDueAmount;
  String? statementDate;
  String? dueDate;
  String? currency;

  CreditCardDetailsResData(
      {this.cardAccountNumber,
      this.limitAmount,
      this.availableAmount,
      this.outstandingAmount,
      this.statementOutsandingAmount,
      this.minDueAmount,
      this.statementDate,
      this.dueDate,
      this.currency});

  CreditCardDetailsResData.fromJson(Map<String, dynamic> json) {
    cardAccountNumber = json['CardAccountNumber'];
    limitAmount = json['LimitAmount'];
    availableAmount = json['AvailableAmount'];
    outstandingAmount = json['OutstandingAmount'];
    statementOutsandingAmount = json['StatementOutsandingAmount'];
    minDueAmount = json['MinDueAmount'];
    statementDate = json['StatementDate'];
    dueDate = json['DueDate'];
    currency = json['Currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardAccountNumber'] = cardAccountNumber;
    data['LimitAmount'] = limitAmount;
    data['AvailableAmount'] = availableAmount;
    data['OutstandingAmount'] = outstandingAmount;
    data['StatementOutsandingAmount'] = statementOutsandingAmount;
    data['MinDueAmount'] = minDueAmount;
    data['StatementDate'] = statementDate;
    data['DueDate'] = dueDate;
    data['Currency'] = currency;
    return data;
  }
}