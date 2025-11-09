/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

//Request
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AccountHolderNameRequestDOM {
  String? accountNumber;
  int? channelId;
  String? encryptedToken;
  String? sID;

  AccountHolderNameRequestDOM(
      {this.accountNumber, this.channelId, this.encryptedToken, this.sID});

  AccountHolderNameRequestDOM.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    channelId = json['ChannelId'];
    encryptedToken = json['EncryptedToken'];
    sID = json['SID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNumber'] = accountNumber;
    data['ChannelId'] = channelId;
    data['EncryptedToken'] = encryptedToken;
    data['SID'] = sID;
    return data;
  }
}

//Response

class AccountHolderNameResponseDOM {
  String? accountName;
  String? accountNumber;
  String? accountStatus;
  String? executionMessage;
  bool? isValid;

  AccountHolderNameResponseDOM(
      {this.accountName,
      this.accountNumber,
      this.accountStatus,
      this.executionMessage,
      this.isValid});

  AccountHolderNameResponseDOM.fromJson(Map<String, dynamic> json) {
    accountName = json['AccountName'];
    accountNumber = json['AccountNumber'];
    accountStatus = json['AccountStatus'];
    executionMessage = json['ExecutionMessage'];
    isValid = json['IsValid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountName'] = accountName;
    data['AccountNumber'] = accountNumber;
    data['AccountStatus'] = accountStatus;
    data['ExecutionMessage'] = executionMessage;
    data['IsValid'] = isValid;
    return data;
  }
}

//Account Holder Name New IBMW New Service Request DOM
class AccountHolderNameNewRequestDOM {
  GlobalRequest? globalRequest;
  late AccountHolderNewServiceData data;

  AccountHolderNameNewRequestDOM({this.globalRequest, required this.data});

  AccountHolderNameNewRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = AccountHolderNewServiceData.fromJson(json['Data']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['Data'] = this.data.toJson();
      return data;
  }
}

class AccountHolderNewServiceData {
  late String accountNo;

  AccountHolderNewServiceData({required this.accountNo});

  AccountHolderNewServiceData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    return data;
  }
}

//Account Holder Name IBMW new Service Response DOM
class AccountHolderNameServiceResponseDOM {
  late GlobalResponse globalResponse;
  AccountHolderNameServiceResponseData? data;

  AccountHolderNameServiceResponseDOM({required this.globalResponse, this.data});

  AccountHolderNameServiceResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
    data = json['Data'] != null ? AccountHolderNameServiceResponseData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
      if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class AccountHolderNameServiceResponseData {
  String? accountNo;
  String? accountName;
  String? accountStatus;
  String? currentBalance;
  String? availableBalance;
  String? customerCode;
  String? mobile;
  String? accountType;
  String? currency;
  String? productName;

  AccountHolderNameServiceResponseData(
      {this.accountNo,
      this.accountName,
      this.accountStatus,
      this.currentBalance,
      this.availableBalance,
      this.customerCode,
      this.mobile,
      this.accountType,
      this.currency,
      this.productName});

  AccountHolderNameServiceResponseData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    accountName = json['AccountName'];
    accountStatus = json['AccountStatus'];
    currentBalance = json['CurrentBalance'];
    availableBalance = json['AvailableBalance'];
    customerCode = json['CustomerCode'];
    mobile = json['Mobile'];
    accountType = json['AccountType'];
    currency = json['Currency'];
    productName = json['ProductName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['AccountName'] = accountName;
    data['AccountStatus'] = accountStatus;
    data['CurrentBalance'] = currentBalance;
    data['AvailableBalance'] = availableBalance;
    data['CustomerCode'] = customerCode;
    data['Mobile'] = mobile;
    data['AccountType'] = accountType;
    data['Currency'] = currency;
    data['ProductName'] = productName;
    return data;
  }
}
