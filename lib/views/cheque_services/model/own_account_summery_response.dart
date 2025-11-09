/*
 * Created on Thu Sep 26 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class OwnAccountSummeryResponse {
  GlobalResponse? globalResponse;
  List<OwnAccountSummeryResponseData>? data;

  OwnAccountSummeryResponse({this.globalResponse, this.data});

  OwnAccountSummeryResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <OwnAccountSummeryResponseData>[];
      json['Data'].forEach((v) {
        data!.add(OwnAccountSummeryResponseData.fromJson(v));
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

class OwnAccountSummeryResponseData {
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
  String? accountOpenDate;
  String? cardVendor;
  bool? isSelected;

  OwnAccountSummeryResponseData(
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
      this.accountOpenDate,
      this.cardVendor});

  OwnAccountSummeryResponseData.fromJson(Map<String, dynamic> json) {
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
    accountOpenDate = json['AccountOpenDate'];
    cardVendor = json['CardVendor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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
    data['AccountOpenDate'] = accountOpenDate;
    data['CardVendor'] = cardVendor;
    return data;
  }
}
