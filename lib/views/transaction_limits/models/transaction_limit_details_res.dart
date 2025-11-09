/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class TransactionLimitDetailsResDom {
  GlobalResponse? globalResponse;
  TransactionLimitDetailsResData? data;

  TransactionLimitDetailsResDom({this.globalResponse, this.data});

  TransactionLimitDetailsResDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? TransactionLimitDetailsResData.fromJson(json['Data']) : null;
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

class TransactionLimitDetailsResData {
  String? profileName;
  String? serviceType;
  String? singleTransactionMinAmount;
  String? singleTransactionMaxAmount;
  String? maxCount;
  String? totalMaxAmount;
  String? numberOfPerformedTransaction;
  String? numberOfRemainingTransaction;
  String? amountOfPerformedTransaction;
  String? amountOfRemainingTransaction;

  TransactionLimitDetailsResData(
      {this.profileName,
      this.serviceType,
      this.singleTransactionMinAmount,
      this.singleTransactionMaxAmount,
      this.maxCount,
      this.totalMaxAmount,
      this.numberOfPerformedTransaction,
      this.numberOfRemainingTransaction,
      this.amountOfPerformedTransaction,
      this.amountOfRemainingTransaction});

  TransactionLimitDetailsResData.fromJson(Map<String, dynamic> json) {
    profileName = json['ProfileName'];
    serviceType = json['ServiceType'];
    singleTransactionMinAmount = json['SingleTransactionMinAmount'];
    singleTransactionMaxAmount = json['SingleTransactionMaxAmount'];
    maxCount = json['MaxCount'];
    totalMaxAmount = json['TotalMaxAmount'];
    numberOfPerformedTransaction = json['NumberOfPerformedTransaction'];
    numberOfRemainingTransaction = json['NumberOfRemainingTransaction'];
    amountOfPerformedTransaction = json['AmountOfPerformedTransaction'];
    amountOfRemainingTransaction = json['AmountOfRemainingTransaction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProfileName'] = profileName;
    data['ServiceType'] = serviceType;
    data['SingleTransactionMinAmount'] = singleTransactionMinAmount;
    data['SingleTransactionMaxAmount'] = singleTransactionMaxAmount;
    data['MaxCount'] = maxCount;
    data['TotalMaxAmount'] = totalMaxAmount;
    data['NumberOfPerformedTransaction'] = numberOfPerformedTransaction;
    data['NumberOfRemainingTransaction'] = numberOfRemainingTransaction;
    data['AmountOfPerformedTransaction'] = amountOfPerformedTransaction;
    data['AmountOfRemainingTransaction'] = amountOfRemainingTransaction;
    return data;
  }
}