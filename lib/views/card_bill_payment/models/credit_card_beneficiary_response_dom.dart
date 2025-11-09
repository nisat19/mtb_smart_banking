/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CreditCardBeneficiaryResponseDom {
  CreditCardBeneficiaryList? creditCardBeneficiaryList;
  GlobalResponse? globalResponse;

  CreditCardBeneficiaryResponseDom(
      {this.creditCardBeneficiaryList, this.globalResponse});

  CreditCardBeneficiaryResponseDom.fromJson(Map<String, dynamic> json) {
    creditCardBeneficiaryList = json['CreditCardBeneficiaryList'] != null
        ? CreditCardBeneficiaryList.fromJson(json['CreditCardBeneficiaryList'])
        : null;
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (creditCardBeneficiaryList != null) {
      data['CreditCardBeneficiaryList'] = creditCardBeneficiaryList!.toJson();
    }
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    return data;
  }
}

class CreditCardBeneficiaryList {
  List<CreditCardBeneficiaryData>? other;
  List<CreditCardBeneficiaryData>? own;

  CreditCardBeneficiaryList({this.other, this.own});

  CreditCardBeneficiaryList.fromJson(Map<String, dynamic> json) {
    if (json['Other'] != null) {
      other = <CreditCardBeneficiaryData>[];
      json['Other'].forEach((v) {
        other!.add(CreditCardBeneficiaryData.fromJson(v));
      });
    }
    if (json['Own'] != null) {
      own = <CreditCardBeneficiaryData>[];
      json['Own'].forEach((v) {
        own!.add(CreditCardBeneficiaryData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (other != null) {
      data['Other'] = other!.map((v) => v.toJson()).toList();
    }
    if (own != null) {
      data['Own'] = own!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CreditCardBeneficiaryData {
  String? benBankCode;
  String? benBankType;
  String? benCardName;
  String? benCardNickName;
  String? benCardNo;
  String? benEmail;
  String? benId;
  String? benMobileNo;
  String? benNID;
  String? userId;

  CreditCardBeneficiaryData(
      {this.benBankCode,
      this.benBankType,
      this.benCardName,
      this.benCardNickName,
      this.benCardNo,
      this.benEmail,
      this.benId,
      this.benMobileNo,
      this.benNID,
      this.userId});

  CreditCardBeneficiaryData.fromJson(Map<String, dynamic> json) {
    benBankCode = json['BenBankCode'];
    benBankType = json['BenBankType'];
    benCardName = json['BenCardName'];
    benCardNickName = json['BenCardNickName'];
    benCardNo = json['BenCardNo'];
    benEmail = json['BenEmail'];
    benId = json['BenId'];
    benMobileNo = json['BenMobileNo'];
    benNID = json['BenNID'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BenBankCode'] = benBankCode;
    data['BenBankType'] = benBankType;
    data['BenCardName'] = benCardName;
    data['BenCardNickName'] = benCardNickName;
    data['BenCardNo'] = benCardNo;
    data['BenEmail'] = benEmail;
    data['BenId'] = benId;
    data['BenMobileNo'] = benMobileNo;
    data['BenNID'] = benNID;
    data['UserId'] = userId;
    return data;
  }
}
