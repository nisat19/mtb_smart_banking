/*
 * Created on Tue Oct 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

//Request DOM

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class InwardOutwardChequeRequest {
  GlobalRequest? globalRequest;
  InwardOutwardChequeRequestData? data;

  InwardOutwardChequeRequest({this.globalRequest, this.data});

  InwardOutwardChequeRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? InwardOutwardChequeRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class InwardOutwardChequeRequestData {
  String? accountNo;
  String? chequeType;

  InwardOutwardChequeRequestData({this.accountNo, this.chequeType});

  InwardOutwardChequeRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeType = json['ChequeType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['ChequeType'] = chequeType;
    return data;
  }
}

//Response DOM

class InwardOutwardChequeResponse {
  GlobalResponse? globalResponse;
  List<InwardOutwardChequeResponseData>? data;

  InwardOutwardChequeResponse({this.globalResponse, this.data});

  InwardOutwardChequeResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <InwardOutwardChequeResponseData>[];
      json['Data'].forEach((v) {
        data!.add(InwardOutwardChequeResponseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class InwardOutwardChequeResponseData {
  String? itemSeqNum;
  String? chequeNum;
  String? accountNum;
  String? amount;
  String? presentingBranch;
  String? issuerBank;
  String? tranDate;
  String? status;
  String? returnReason;
  String? representment;
  String? issuingBranch;
  String? presentingBank;
  String? issuingBankCode;
  String? presentingBankCode;
  String? chequeType;
  String? bankImage;

  InwardOutwardChequeResponseData(
      {this.itemSeqNum,
      this.chequeNum,
      this.accountNum,
      this.amount,
      this.presentingBranch,
      this.issuerBank,
      this.tranDate,
      this.status,
      this.returnReason,
      this.representment,
      this.issuingBranch,
      this.presentingBank,
      this.issuingBankCode,
      this.presentingBankCode,
      this.chequeType,
      this.bankImage});

  InwardOutwardChequeResponseData.fromJson(Map<String, dynamic> json) {
    itemSeqNum = json['ItemSeqNum'];
    chequeNum = json['ChequeNum'];
    accountNum = json['AccountNum'];
    amount = json['Amount'];
    presentingBranch = json['PresentingBranch'];
    issuerBank = json['IssuerBank'];
    tranDate = json['TranDate'];
    status = json['Status'];
    returnReason = json['ReturnReason'];
    representment = json['Representment'];
    issuingBranch = json['IssuingBranch'];
    presentingBank = json['PresentingBank'];
    issuingBankCode = json['IssuingBankCode'];
    presentingBankCode = json['PresentingBankCode'];
    chequeType = json['ChequeType'];
    bankImage = json['BankImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ItemSeqNum'] = itemSeqNum;
    data['ChequeNum'] = chequeNum;
    data['AccountNum'] = accountNum;
    data['Amount'] = amount;
    data['PresentingBranch'] = presentingBranch;
    data['IssuerBank'] = issuerBank;
    data['TranDate'] = tranDate;
    data['Status'] = status;
    data['ReturnReason'] = returnReason;
    data['Representment'] = representment;
    data['IssuingBranch'] = issuingBranch;
    data['PresentingBank'] = presentingBank;
    data['IssuingBankCode'] = issuingBankCode;
    data['PresentingBankCode'] = presentingBankCode;
    data['ChequeType'] = chequeType;
    data['BankImage'] = bankImage;
    return data;
  }
}
