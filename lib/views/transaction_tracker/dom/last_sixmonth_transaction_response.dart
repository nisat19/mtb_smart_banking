/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class LastSixMonthTransactionResponse {
  GlobalResponse? globalResponse;
  Data? data;

  LastSixMonthTransactionResponse({this.globalResponse, this.data});

  LastSixMonthTransactionResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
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

class Data {
  List<MonthWiseGraph>? monthWiseGraph;
  String? totalAmount;
  String? averageAmount;
  String? timeline;
  String? fT;
  String? otherBankFT;
  String? mFS;
  String? tOPUP;
  String? ownBankCardPayment;
  String? otherBankCardPayment;
  String? fASTFUND;
  String? fees;
  String? utility;
  String? chartLevel;

  Data(
      {this.monthWiseGraph,
      this.totalAmount,
      this.averageAmount,
      this.timeline,
      this.fT,
      this.otherBankFT,
      this.mFS,
      this.tOPUP,
      this.ownBankCardPayment,
      this.otherBankCardPayment,
      this.fASTFUND,
      this.fees,
      this.utility,
      this.chartLevel});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['MonthWiseGraph'] != null) {
      monthWiseGraph = <MonthWiseGraph>[];
      json['MonthWiseGraph'].forEach((v) {
        monthWiseGraph!.add(MonthWiseGraph.fromJson(v));
      });
    }
    totalAmount = json['TotalAmount'];
    averageAmount = json['AverageAmount'];
    timeline = json['Timeline'];
    fT = json['FT'];
    otherBankFT = json['OtherBankFT'];
    mFS = json['MFS'];
    tOPUP = json['TOPUP'];
    ownBankCardPayment = json['OwnBankCardPayment'];
    otherBankCardPayment = json['OtherBankCardPayment'];
    fASTFUND = json['FASTFUND'];
    fees = json['Fees'];
    utility = json['Utility'];
    chartLevel = json['ChartLevel'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (monthWiseGraph != null) {
      data['MonthWiseGraph'] =
          monthWiseGraph!.map((v) => v.toJson()).toList();
    }
    data['TotalAmount'] = totalAmount;
    data['AverageAmount'] = averageAmount;
    data['Timeline'] = timeline;
    data['FT'] = fT;
    data['OtherBankFT'] = otherBankFT;
    data['MFS'] = mFS;
    data['TOPUP'] = tOPUP;
    data['OwnBankCardPayment'] = ownBankCardPayment;
    data['OtherBankCardPayment'] = otherBankCardPayment;
    data['FASTFUND'] = fASTFUND;
    data['Fees'] = fees;
    data['Utility'] = utility;
    data['ChartLevel'] = chartLevel;
    return data;
  }
}

class MonthWiseGraph {
  String? month;
  String? monthName;
  String? year;
  String? totalAmount;
  String? noOfTrx;
  String? category;

  MonthWiseGraph(
      {this.month,
      this.monthName,
      this.year,
      this.totalAmount,
      this.noOfTrx,
      this.category});

  MonthWiseGraph.fromJson(Map<String, dynamic> json) {
    month = json['Month'];
    monthName = json['MonthName'];
    year = json['Year'];
    totalAmount = json['TotalAmount'];
    noOfTrx = json['NoOfTrx'];
    category = json['Category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Month'] = month;
    data['MonthName'] = monthName;
    data['Year'] = year;
    data['TotalAmount'] = totalAmount;
    data['NoOfTrx'] = noOfTrx;
    data['Category'] = category;
    return data;
  }
}