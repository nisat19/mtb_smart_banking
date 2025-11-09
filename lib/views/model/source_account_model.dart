import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SourceAccountReq {
  GlobalRequest? globalRequest;
  SourceAccountData? data;
  Token? token;
  String? sessionRefId;
  String? requestIP;
  String? serviceType;
  String? requestRefId;

  SourceAccountReq(
      {this.globalRequest,
      this.data,
      this.token,
      this.sessionRefId,
      this.requestIP,
      this.serviceType,
      this.requestRefId});

  SourceAccountReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? SourceAccountData.fromJson(json['Data']) : null;
    token = json['Token'] != null ? Token.fromJson(json['Token']) : null;
    sessionRefId = json['SessionRefId'];
    requestIP = json['RequestIP'];
    serviceType = json['ServiceType'];
    requestRefId = json['RequestRefId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (token != null) {
      data['Token'] = token!.toJson();
    }
    data['SessionRefId'] = sessionRefId;
    data['RequestIP'] = requestIP;
    data['ServiceType'] = serviceType;
    data['RequestRefId'] = requestRefId;
    return data;
  }
}

class SourceAccountData {
  String? prodType;

  SourceAccountData({this.prodType});

  SourceAccountData.fromJson(Map<String, dynamic> json) {
    prodType = json['ProdType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProdType'] = prodType;
    return data;
  }
}

class Token {
  String? userId;
  String? deviceId;
  String? plainText;

  Token({this.userId, this.deviceId, this.plainText});

  Token.fromJson(Map<String, dynamic> json) {
    userId = json['UserId'];
    deviceId = json['DeviceId'];
    plainText = json['PlainText'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UserId'] = userId;
    data['DeviceId'] = deviceId;
    data['PlainText'] = plainText;
    return data;
  }
}

// Response

class SourceAccountRes {
  GlobalResponse? globalResponse;
  List<AccountInfoData>? data;

  SourceAccountRes({this.globalResponse, this.data});

  SourceAccountRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <AccountInfoData>[];
      json['Data'].forEach((v) {
        data!.add(AccountInfoData.fromJson(v));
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

class AccountInfoData {
  String? accountNo;
  String? accountName;
  String? balance;
  String? accountProductName;
  String? eligibleFor;
  String? isKYC;
  String? accountType;
  String? accountSubType;
  String? accountStatus;

  AccountInfoData(
      {this.accountNo,
      this.accountName,
      this.balance,
      this.accountProductName,
      this.eligibleFor,
      this.isKYC,
      this.accountType,
      this.accountSubType,
      this.accountStatus});

  AccountInfoData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    accountName = json['AccountName'];
    balance = json['Balance'];
    accountProductName = json['AccountProductName'];
    eligibleFor = json['EligibleFor'];
    isKYC = json['IsKYC'];
    accountType = json['AccountType'];
    accountSubType = json['AccountSubType'];
    accountStatus = json['AccountStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['AccountName'] = accountName;
    data['Balance'] = balance;
    data['AccountProductName'] = accountProductName;
    data['EligibleFor'] = eligibleFor;
    data['IsKYC'] = isKYC;
    data['AccountType'] = accountType;
    data['AccountSubType'] = accountSubType;
    data['AccountStatus'] = accountStatus;
    return data;
  }
}
