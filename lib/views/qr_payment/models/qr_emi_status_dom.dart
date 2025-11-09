import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Request DOM
class QrEmiStatusReqDom {
  GlobalRequest? globalRequest;
  QrEmiStatusReqData? data;

  QrEmiStatusReqDom({
    this.globalRequest,
    this.data,
  });

  QrEmiStatusReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? QrEmiStatusReqData.fromJson(json['Data']) : null;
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

class QrEmiStatusReqData {
  String? amount;
  String? merchantId;

  QrEmiStatusReqData({
    this.amount,
    this.merchantId,
  });

  QrEmiStatusReqData.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    merchantId = json['MerchantId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Amount'] = amount;
    data['MerchantId'] = merchantId;
    return data;
  }
}

//Response DOM
class QrEmiStatusResDOM {
  GlobalResponse? globalResponse;
  QrEmiStatusResData? data;

  QrEmiStatusResDOM({this.globalResponse, this.data});

  QrEmiStatusResDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data =
        json['Data'] != null ? QrEmiStatusResData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class QrEmiStatusResData {
  String? merchantId;
  String? merchantName;
  String? emiStatus;
  List<EmiTenure>? emiTenure;
  String? clientID;
  String? corporateName;
  String? terminalId;
  String? dbaName;
  String? merchantMobile;

  QrEmiStatusResData(
      {this.merchantId,
      this.merchantName,
      this.emiStatus,
      this.emiTenure,
      this.clientID,
      this.corporateName,
      this.terminalId,
      this.dbaName,
      this.merchantMobile});

  QrEmiStatusResData.fromJson(Map<String, dynamic> json) {
    merchantId = json['merchantId'];
    merchantName = json['merchantName'];
    emiStatus = json['emiStatus'];
    if (json['emiTenure'] != null) {
      emiTenure = <EmiTenure>[];
      json['emiTenure'].forEach((v) {
        emiTenure!.add(EmiTenure.fromJson(v));
      });
    }
    clientID = json['clientID'];
    corporateName = json['corporateName'];
    terminalId = json['terminalId'];
    dbaName = json['dbaName'];
    merchantMobile = json['merchantMobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['merchantId'] = merchantId;
    data['merchantName'] = merchantName;
    data['emiStatus'] = emiStatus;
    if (emiTenure != null) {
      data['emiTenure'] = emiTenure!.map((v) => v.toJson()).toList();
    }
    data['clientID'] = clientID;
    data['corporateName'] = corporateName;
    data['terminalId'] = terminalId;
    data['dbaName'] = dbaName;
    data['merchantMobile'] = merchantMobile;
    return data;
  }
}

class EmiTenure {
  String? emiDuration;
  String? emiSize;
  String? interestRate;

  EmiTenure({this.emiDuration, this.emiSize, this.interestRate});

  EmiTenure.fromJson(Map<String, dynamic> json) {
    emiDuration = json['EmiDuration'];
    emiSize = json['EmiSize'];
    interestRate = json['InterestRate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['EmiDuration'] = emiDuration;
    data['EmiSize'] = emiSize;
    data['InterestRate'] = interestRate;
    return data;
  }
}
