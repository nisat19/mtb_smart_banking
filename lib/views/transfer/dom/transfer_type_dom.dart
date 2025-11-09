/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//? Request DOM
class TransferTypeRequestDOM {
  GlobalRequest? globalRequest;
  TransferTypeRequestData? data;

  TransferTypeRequestDOM({this.globalRequest, this.data});

  TransferTypeRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? TransferTypeRequestData.fromJson(json['Data'])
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

//?Request Data
class TransferTypeRequestData {
  String? transferType;
  String? beneficiaryId;
  String? bankCode;
  String? drAccountType;

  TransferTypeRequestData(
      {this.transferType,
      this.beneficiaryId,
      this.bankCode,
      this.drAccountType});

  TransferTypeRequestData.fromJson(Map<String, dynamic> json) {
    transferType = json['TransferType'];
    beneficiaryId = json['BeneficiaryId'];
    bankCode = json['BankCode'];
    drAccountType = json['DrAccountType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TransferType'] = transferType;
    data['BeneficiaryId'] = beneficiaryId;
    data['BankCode'] = bankCode;
    data['DrAccountType'] = drAccountType;
    return data;
  }
}

//?Response DOM
class TransferTypeResponseDOM {
  GlobalResponse? globalResponse;
  List<TransferTypeResponseData>? data;

  TransferTypeResponseDOM({this.globalResponse, this.data});

  TransferTypeResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <TransferTypeResponseData>[];
      json['Data'].forEach((v) {
        data!.add(TransferTypeResponseData.fromJson(v));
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

//?Response Data
class TransferTypeResponseData {
  int? id;
  String? name;
  String? image;
  String? serviceType;
  String? purpose;
  int? oTPId;
  int? msisdnLength;
  bool? isEnabled;
  String? serviceNote;
  String? chargeType;
  String? chargeAmount;
  String? serviceUrl;
  List<DashboardItem>? popupItems;
  IconData? iconData;
  dynamic contentName;

  TransferTypeResponseData(
      {this.id,
      this.name,
      this.image,
      this.serviceType,
      this.purpose,
      this.oTPId,
      this.msisdnLength,
      this.isEnabled,
      this.serviceNote,
      this.chargeType,
      this.chargeAmount,
      this.serviceUrl,
      this.popupItems, 
      this.iconData,
      this.contentName});

  TransferTypeResponseData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    image = json['Image'];
    serviceType = json['ServiceType'];
    purpose = json['Purpose'];
    oTPId = json['OTPId'];
    msisdnLength = json['MsisdnLength'];
    isEnabled = json['IsEnabled'];
    serviceNote = json['ServiceNote'];
    chargeType = json['ChargeType'];
    chargeAmount = json['ChargeAmount'];
    serviceUrl = json['ServiceUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Name'] = name;
    data['Image'] = image;
    data['ServiceType'] = serviceType;
    data['Purpose'] = purpose;
    data['OTPId'] = oTPId;
    data['MsisdnLength'] = msisdnLength;
    data['IsEnabled'] = isEnabled;
    data['ServiceNote'] = serviceNote;
    data['ChargeType'] = chargeType;
    data['ChargeAmount'] = chargeAmount;
    data['ServiceUrl'] = serviceUrl;
    return data;
  }
}
