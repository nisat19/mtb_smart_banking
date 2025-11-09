import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class MicroContentResp {
  GlobalResponse? globalResponse;
  MicroContentRespData? data;

  MicroContentResp({this.globalResponse, this.data});

  MicroContentResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? MicroContentRespData.fromJson(json['Data'])
        : null;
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

class MicroContentRespData {
  String? url;
  bool isTapToTalk = false;

  MicroContentRespData({this.url, this.isTapToTalk = false});

  MicroContentRespData.fromJson(Map<String, dynamic> json) {
    url = json['Url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Url'] = url;
    return data;
  }
}

// Redirect
class MicrositeRedirectReq {
  MicrositeRedirectReqData? data;
  GlobalRequest? globalRequest;
  String? serviceType;

  MicrositeRedirectReq({this.data, this.globalRequest, this.serviceType});

  MicrositeRedirectReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? MicrositeRedirectReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class MicrositeRedirectReqData {
  String? micrositeRedirectUrl;

  MicrositeRedirectReqData({this.micrositeRedirectUrl});

  MicrositeRedirectReqData.fromJson(Map<String, dynamic> json) {
    micrositeRedirectUrl = json['MicrositeRedirectUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['MicrositeRedirectUrl'] = micrositeRedirectUrl;
    return data;
  }
}

class MicrositeRedirectResp {
  GlobalResponse? globalResponse;
  MicrositeRedirectData? data;

  MicrositeRedirectResp({this.globalResponse, this.data});

  MicrositeRedirectResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? MicrositeRedirectData.fromJson(json['Data'])
        : null;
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

class MicrositeRedirectData {
  String? billNo;
  String? totalBillAmount;
  String? merchantName;
  String? chargeAmt;
  String? vatAmt;
  String? totalAmount;

  MicrositeRedirectData(
      {this.billNo,
      this.totalBillAmount,
      this.merchantName,
      this.chargeAmt,
      this.vatAmt,
      this.totalAmount});

  MicrositeRedirectData.fromJson(Map<String, dynamic> json) {
    billNo = json['BillNo'];
    totalBillAmount = json['TotalBillAmount'];
    merchantName = json['MerchantName'];
    chargeAmt = json['ChargeAmt'];
    vatAmt = json['VatAmt'];
    totalAmount = json['TotalAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BillNo'] = billNo;
    data['TotalBillAmount'] = totalBillAmount;
    data['MerchantName'] = merchantName;
    data['ChargeAmt'] = chargeAmt;
    data['VatAmt'] = vatAmt;
    data['TotalAmount'] = totalAmount;
    return data;
  }
}

// History

class GlobalRequestWithClientID {
  GlobalRequestWithClientIDData? data;
  GlobalRequest? globalRequest;

  GlobalRequestWithClientID({this.data, this.globalRequest});

  GlobalRequestWithClientID.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? GlobalRequestWithClientIDData.fromJson(json['Data'])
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

class GlobalRequestWithClientIDData {
  String? clientId;

  GlobalRequestWithClientIDData({this.clientId});

  GlobalRequestWithClientIDData.fromJson(Map<String, dynamic> json) {
    clientId = json['ClientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ClientId'] = clientId;
    return data;
  }
}

class MicrositeHistoryResp {
  GlobalResponse? globalResponse;
  List<MicrositeHistoryRespData>? data;

  MicrositeHistoryResp({this.globalResponse, this.data});

  MicrositeHistoryResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <MicrositeHistoryRespData>[];
      json['Data'].forEach((v) {
        data!.add(MicrositeHistoryRespData.fromJson(v));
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

class MicrositeHistoryRespData {
  String? billNo;
  String? billAmount;
  String? vAT;
  String? charge;
  String? totalAmount;
  String? transactionDate;
  String? status;
  bool? isCancellable;
  String? businessDate;
  String? items;
  String? variation;
  String? qty;

  MicrositeHistoryRespData(
      {this.billNo,
      this.billAmount,
      this.vAT,
      this.charge,
      this.totalAmount,
      this.transactionDate,
      this.status,
      this.isCancellable,
      this.businessDate,
      this.items,
      this.variation,
      this.qty});

  MicrositeHistoryRespData.fromJson(Map<String, dynamic> json) {
    billNo = json['BillNo'];
    billAmount = json['BillAmount'];
    vAT = json['VAT'];
    charge = json['Charge'];
    totalAmount = json['TotalAmount'];
    transactionDate = json['TransactionDate'];
    status = json['Status'];
    isCancellable = json['IsCancellable'];
    businessDate = json['BusinessDate'];
    items = json['Items'];
    variation = json['Variation'];
    qty = json['Qty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BillNo'] = billNo;
    data['BillAmount'] = billAmount;
    data['VAT'] = vAT;
    data['Charge'] = charge;
    data['TotalAmount'] = totalAmount;
    data['TransactionDate'] = transactionDate;
    data['Status'] = status;
    data['IsCancellable'] = isCancellable;
    data['BusinessDate'] = businessDate;
    data['Items'] = items;
    data['Variation'] = variation;
    data['Qty'] = qty;
    return data;
  }
}

// Cancel

class MicrositeCancelReq {
  MicrositeCancelReqData? data;
  GlobalRequest? globalRequest;
  String? serviceType;

  MicrositeCancelReq({this.data, this.globalRequest, this.serviceType});

  MicrositeCancelReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? MicrositeCancelReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class MicrositeCancelReqData {
  String? billNo;

  MicrositeCancelReqData({this.billNo});

  MicrositeCancelReqData.fromJson(Map<String, dynamic> json) {
    billNo = json['BillNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BillNo'] = billNo;
    return data;
  }
}

// Cancel Response
class MicrositeCancelResp {
  GlobalResponse? globalResponse;
  MicrositeCancelRespData? data;

  MicrositeCancelResp({this.globalResponse, this.data});

  MicrositeCancelResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? MicrositeCancelRespData.fromJson(json['Data'])
        : null;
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

class MicrositeCancelRespData {
  String? formTemplate;

  MicrositeCancelRespData({this.formTemplate});

  MicrositeCancelRespData.fromJson(Map<String, dynamic> json) {
    formTemplate = json['FormTemplate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FormTemplate'] = formTemplate;
    return data;
  }
}

// Micro Payment Request
class MicroPaymentReq {
  MicroPaymentReqData? data;
  GlobalRequest? globalRequest;

  MicroPaymentReq({this.data, this.globalRequest});

  MicroPaymentReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? MicroPaymentReqData.fromJson(json['Data'])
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

class MicroPaymentReqData {
  String? billNo;
  String? clientId;
  String? drAccountNo;
  String? drAccountType;
  OTPServiceVerification? oTPServiceVerification;
  String? totalAmount;

  MicroPaymentReqData(
      {this.billNo,
      this.clientId,
      this.drAccountNo,
      this.drAccountType,
      this.oTPServiceVerification,
      this.totalAmount});

  MicroPaymentReqData.fromJson(Map<String, dynamic> json) {
    billNo = json['BillNo'];
    clientId = json['ClientId'];
    drAccountNo = json['DrAccountNo'];
    drAccountType = json['DrAccountType'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
    totalAmount = json['TotalAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BillNo'] = billNo;
    data['ClientId'] = clientId;
    data['DrAccountNo'] = drAccountNo;
    data['DrAccountType'] = drAccountType;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    data['TotalAmount'] = totalAmount;
    return data;
  }
}

// Response

class MicroPaymentResp {
  GlobalResponse? globalResponse;
  MicroPaymentRespData? data;

  MicroPaymentResp({this.globalResponse, this.data});

  MicroPaymentResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? MicroPaymentRespData.fromJson(json['Data'])
        : null;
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

class MicroPaymentRespData {
  bool? isPaymentSuccess;
  bool? isAutoRefund;
  String? txnRefNo;
  String? transactionId;
  String? formTemplate;
  String? redirectUrl;

  MicroPaymentRespData(
      {this.isPaymentSuccess,
      this.isAutoRefund,
      this.txnRefNo,
      this.transactionId,
      this.formTemplate,
      this.redirectUrl});

  MicroPaymentRespData.fromJson(Map<String, dynamic> json) {
    isPaymentSuccess = json['IsPaymentSuccess'];
    isAutoRefund = json['IsAutoRefund'];
    txnRefNo = json['TxnRefNo'];
    transactionId = json['TransactionId'];
    formTemplate = json['FormTemplate'];
    redirectUrl = json['RedirectUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsPaymentSuccess'] = isPaymentSuccess;
    data['IsAutoRefund'] = isAutoRefund;
    data['TxnRefNo'] = txnRefNo;
    data['TransactionId'] = transactionId;
    data['FormTemplate'] = formTemplate;
    data['RedirectUrl'] = redirectUrl;
    return data;
  }
}
