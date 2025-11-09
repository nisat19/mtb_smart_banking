import 'package:mtb_smart_banking/views/model/global_request.dart';

class TopupBundleRequest {
  TopupBundleData? data;
  GlobalRequest? globalRequest;

  TopupBundleRequest({this.data, this.globalRequest});

  TopupBundleRequest.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? TopupBundleData.fromJson(json['Data']) : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (this.globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class TopupBundleData {
  String? operatorId;
  String? paymentType;

  TopupBundleData({this.operatorId, this.paymentType});

  TopupBundleData.fromJson(Map<String, dynamic> json) {
    operatorId = json['OperatorId'];
    paymentType = json['PaymentType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['OperatorId'] = operatorId;
    data['PaymentType'] = paymentType;
    return data;
  }
}
