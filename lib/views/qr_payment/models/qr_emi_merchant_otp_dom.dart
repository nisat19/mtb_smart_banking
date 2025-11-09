/*
 * Created on Tue Dec 03 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

//Request DOM
import 'package:mtb_smart_banking/views/model/global_request.dart';

class QrEmiMerchantOtpReqDom {
  GlobalRequest? globalRequest;
  QrEmiMerchantOtpReqData? data;

  QrEmiMerchantOtpReqDom({this.globalRequest, this.data});

  QrEmiMerchantOtpReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? new GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? new QrEmiMerchantOtpReqData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class QrEmiMerchantOtpReqData {
  String? mobileNumber;
  String? emailAddress;
  String? purpose;
  String? oTPType;
  String? oTPId;
  bool? isResent;
  String? merchantId;
  String? merchantName;
  String? appsReferenceCode;
  String? oTPReferenceCode;
  String? tenorAmount;
  String? tenor;
  String? totalAmount;

  QrEmiMerchantOtpReqData(
      {this.mobileNumber,
      this.emailAddress,
      this.purpose,
      this.oTPType,
      this.oTPId,
      this.isResent,
      this.merchantId,
      this.merchantName,
      this.appsReferenceCode,
      this.oTPReferenceCode,
      this.tenorAmount,
      this.tenor,
      this.totalAmount});

  QrEmiMerchantOtpReqData.fromJson(Map<String, dynamic> json) {
    mobileNumber = json['MobileNumber'];
    emailAddress = json['EmailAddress'];
    purpose = json['Purpose'];
    oTPType = json['OTPType'];
    oTPId = json['OTPId'];
    isResent = json['IsResent'];
    merchantId = json['MerchantId'];
    merchantName = json['MerchantName'];
    appsReferenceCode = json['AppsReferenceCode'];
    oTPReferenceCode = json['OTPReferenceCode'];
    tenorAmount = json['TenorAmount'];
    tenor = json['Tenor'];
    totalAmount = json['TotalAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['MobileNumber'] = mobileNumber;
    data['EmailAddress'] = emailAddress;
    data['Purpose'] = purpose;
    data['OTPType'] = oTPType;
    data['OTPId'] = oTPId;
    data['IsResent'] = isResent;
    data['MerchantId'] = merchantId;
    data['MerchantName'] = merchantName;
    data['AppsReferenceCode'] = appsReferenceCode;
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['TenorAmount'] = tenorAmount;
    data['Tenor'] = tenor;
    data['TotalAmount'] = totalAmount;
    return data;
  }
}