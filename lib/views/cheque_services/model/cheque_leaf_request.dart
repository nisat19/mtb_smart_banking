/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class ChequeLeafResponse {
  GlobalResponse? globalResponse;
  ChequeLeafResponseData? data;

  ChequeLeafResponse({this.globalResponse, this.data});

  ChequeLeafResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? new ChequeLeafResponseData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}


class ChequeLeafResponseData {
  List<Accounts>? accounts;
  List<int>? chequeLeaf;

  ChequeLeafResponseData({this.accounts, this.chequeLeaf});

  ChequeLeafResponseData.fromJson(Map<String, dynamic> json) {
    if (json['Accounts'] != null) {
      accounts = <Accounts>[];
      json['Accounts'].forEach((v) {
        accounts!.add(Accounts.fromJson(v));
      });
    }
    chequeLeaf = json['ChequeLeaf'].cast<int>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (accounts != null) {
      data['Accounts'] = accounts!.map((v) => v.toJson()).toList();
    }
    data['ChequeLeaf'] = chequeLeaf;
    return data;
  }
}

class Accounts {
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

  Accounts(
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

  Accounts.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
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