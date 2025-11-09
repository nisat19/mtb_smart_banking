import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class FeesPaymentReq {
  GlobalRequest? globalRequest;
  Map<String, dynamic>? data;
  String? serviceType;

  FeesPaymentReq({this.globalRequest, this.data, this.serviceType});

  FeesPaymentReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'];
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data;
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

// Response
class FeesPaymentRes {
  GlobalResponse? globalResponse;
  PaymentResData? data;

  FeesPaymentRes({this.globalResponse, this.data});

  FeesPaymentRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? PaymentResData.fromJson(json['Data']) : null;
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

class PaymentResData {
  bool? isPaymentSuccess;
  String? txnRefNo;
  String? transactionId;

  PaymentResData({this.isPaymentSuccess, this.txnRefNo, this.transactionId});

  PaymentResData.fromJson(Map<String, dynamic> json) {
    isPaymentSuccess = json['IsPaymentSuccess'];
    txnRefNo = json['TxnRefNo'];
    transactionId = json['TransactionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsPaymentSuccess'] = isPaymentSuccess;
    data['TxnRefNo'] = txnRefNo;
    data['TransactionId'] = transactionId;
    return data;
  }
}
