/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class GetBillModel {
  GlobalRequest? globalRequest;
  GetBillReqData? data;
  String? serviceType;

  GetBillModel({this.globalRequest, this.data, this.serviceType});

  GetBillModel.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? GetBillReqData.fromJson(json['Data']) : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class GetBillReqData {
  String? billNo;
  String? paymentType;

  GetBillReqData({this.billNo,this.paymentType});

  GetBillReqData.fromJson(Map<String, dynamic> json) {
    billNo = json['BillNo'];
    paymentType = json['PaymentType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BillNo'] = billNo;
    data['PaymentType'] = paymentType;
    return data;
  }
}

// Response

class GetBillResModel {
  GlobalResponse? globalResponse;
  BillResData? data;

  GetBillResModel({this.globalResponse, this.data});

  GetBillResModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? BillResData.fromJson(json['Data']) : null;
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

class BillResData {
  String? nid;
  String? pid;
  String? referenceNo;
  String? instPaidCount;
  String? instPaidAmount;
  String? mobileNo;
  String? email;
  String? pensionHolderName;
  String? installmentAmount;
  String? payIntervalType;
  String? payablePerInstallment;
  String? schemeName;
  String? currency;
  String? totalDueInstallmentCount;
  String? totalDueInstallmentAmount;
  String? totalFineAmount;
  String? grandTotalDueAmount;

  BillResData(
      {this.nid,
      this.pid,
      this.referenceNo,
      this.instPaidCount,
      this.instPaidAmount,
      this.mobileNo,
      this.email,
      this.pensionHolderName,
      this.installmentAmount,
      this.payIntervalType,
      this.payablePerInstallment,
      this.schemeName,
      this.currency,
      this.totalDueInstallmentCount,
      this.totalDueInstallmentAmount,
      this.totalFineAmount,
      this.grandTotalDueAmount});

  BillResData.fromJson(Map<String, dynamic> json) {
    nid = json['Nid'];
    pid = json['Pid'];
    referenceNo = json['ReferenceNo'];
    instPaidCount = json['InstPaidCount'];
    instPaidAmount = json['InstPaidAmount'];
    mobileNo = json['MobileNo'];
    email = json['Email'];
    pensionHolderName = json['PensionHolderName'];
    installmentAmount = json['InstallmentAmount'];
    payIntervalType = json['PayIntervalType'];
    payablePerInstallment = json['PayablePerInstallment'];
    schemeName = json['SchemeName'];
    currency = json['Currency'];
    totalDueInstallmentCount = json['TotalDueInstallmentCount'];
    totalDueInstallmentAmount = json['TotalDueInstallmentAmount'];
    totalFineAmount = json['TotalFineAmount'];
    grandTotalDueAmount = json['GrandTotalDueAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['Pid'] = pid;
    data['ReferenceNo'] = referenceNo;
    data['InstPaidCount'] = instPaidCount;
    data['InstPaidAmount'] = instPaidAmount;
    data['MobileNo'] = mobileNo;
    data['Email'] = email;
    data['PensionHolderName'] = pensionHolderName;
    data['InstallmentAmount'] = installmentAmount;
    data['PayIntervalType'] = payIntervalType;
    data['PayablePerInstallment'] = payablePerInstallment;
    data['SchemeName'] = schemeName;
    data['Currency'] = currency;
    data['TotalDueInstallmentCount'] = totalDueInstallmentCount;
    data['TotalDueInstallmentAmount'] = totalDueInstallmentAmount;
    data['TotalFineAmount'] = totalFineAmount;
    data['GrandTotalDueAmount'] = grandTotalDueAmount;
    return data;
  }
}
