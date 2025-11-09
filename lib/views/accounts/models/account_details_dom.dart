/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Account Details Request DOM
class AccountDetailsReqDOM {
  AccountDetailsReqData? data;
  GlobalRequest? globalRequest;

  AccountDetailsReqDOM({this.data, this.globalRequest});

  AccountDetailsReqDOM.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? AccountDetailsReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class AccountDetailsReqData {
  String? accountNo;

  AccountDetailsReqData({this.accountNo});

  AccountDetailsReqData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    return data;
  }
}

//Account Details Response DOM
class AccountDetailsResDOM {
  GlobalResponse? globalResponse;
  AccountDetailsResData? data;

  AccountDetailsResDOM({this.globalResponse, this.data});

  AccountDetailsResDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? AccountDetailsResData.fromJson(json['Data']) : null;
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

class AccountDetailsResData {
  AccountInfoDetailKeyValue? accountInfoDetailKeyValue;
  List<AccountKeyValuePair>? keyValuePair;

  AccountDetailsResData({this.accountInfoDetailKeyValue, this.keyValuePair});

  AccountDetailsResData.fromJson(Map<String, dynamic> json) {
    accountInfoDetailKeyValue = json['AccountInfoDetailKeyValue'] != null
        ? AccountInfoDetailKeyValue.fromJson(json['AccountInfoDetailKeyValue'])
        : null;
    if (json['KeyValuePair'] != null) {
      keyValuePair = <AccountKeyValuePair>[];
      json['KeyValuePair'].forEach((v) {
        keyValuePair!.add(AccountKeyValuePair.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (accountInfoDetailKeyValue != null) {
      data['AccountInfoDetailKeyValue'] = accountInfoDetailKeyValue!.toJson();
    }
    if (keyValuePair != null) {
      data['KeyValuePair'] = keyValuePair!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AccountInfoDetailKeyValue {
  String? downloadAdvice;
  String? productName;
  String? availableBalance;
  String? currencyName;
  String? matureDate;
  String? noOfPaidInstallment;
  String? noOfDueInstallment;
  String? totalNoOfInstallment;
  String? interestRateYearly;
  String? term;
  String? openingDate;
  String? accountNo;
  String? accountProductType;
  String? status;
  String? endDate;
  String? installmentAmount;
  String? outstandingBalance;
  String? principalAmount;
  String? holdAmount;

  AccountInfoDetailKeyValue(
      {this.downloadAdvice,
      this.productName,
      this.availableBalance,
      this.currencyName,
      this.matureDate,
      this.noOfPaidInstallment,
      this.noOfDueInstallment,
      this.totalNoOfInstallment,
      this.interestRateYearly,
      this.term,
      this.openingDate,
      this.accountNo,
      this.accountProductType,
      this.status,
      this.endDate,
      this.installmentAmount,
      this.outstandingBalance,
      this.principalAmount,
      this.holdAmount});

  AccountInfoDetailKeyValue.fromJson(Map<String, dynamic> json) {
    downloadAdvice = json['Download_Advice'];
    productName = json['Product_Name'];
    availableBalance = json['Available_Balance'];
    currencyName = json['Currency_Name'];
    matureDate = json['Mature_Date'];
    noOfPaidInstallment = json['No_Of_Paid_Installment'];
    noOfDueInstallment = json['No_Of_Due_Installment'];
    totalNoOfInstallment = json['Total_No_Of_Installment'];
    interestRateYearly = json['Interest_Rate_Yearly'];
    term = json['Term'];
    openingDate = json['Opening_Date'];
    accountNo = json['Account_No'];
    accountProductType = json['Account_Product_Type'];
    status = json['Status'];
    endDate = json['End_Date'];
    installmentAmount = json['Installment_Amount'];
    outstandingBalance = json['Outstanding_Balance'];
    principalAmount = json['Principal_Amount'];
    holdAmount = json['Hold_Amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Download_Advice'] = downloadAdvice;
    data['Product_Name'] = productName;
    data['Available_Balance'] = availableBalance;
    data['Currency_Name'] = currencyName;
    data['Mature_Date'] = matureDate;
    data['No_Of_Paid_Installment'] = noOfPaidInstallment;
    data['No_Of_Due_Installment'] = noOfDueInstallment;
    data['Total_No_Of_Installment'] = totalNoOfInstallment;
    data['Interest_Rate_Yearly'] = interestRateYearly;
    data['Term'] = term;
    data['Opening_Date'] = openingDate;
    data['Account_No'] = accountNo;
    data['Account_Product_Type'] = accountProductType;
    data['Status'] = status;
    data['End_Date'] = endDate;
    data['Installment_Amount'] = installmentAmount;
    data['Outstanding_Balance'] = outstandingBalance;
    data['Principal_Amount'] = principalAmount;
    data['Hold_Amount'] = holdAmount;
    return data;
  }
}

class AccountKeyValuePair {
  String? keyName;
  String? keyValue;

  AccountKeyValuePair({this.keyName, this.keyValue});

  AccountKeyValuePair.fromJson(Map<String, dynamic> json) {
    keyName = json['KeyName'];
    keyValue = json['KeyValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['KeyName'] = keyName;
    data['KeyValue'] = keyValue;
    return data;
  }
}
