import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardBalanceRequest {
  GlobalRequest? globalRequest;
  BalanceReqData? data;

  CardBalanceRequest({this.globalRequest, this.data});

  CardBalanceRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? BalanceReqData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class BalanceReqData {
  String? cardPAN;

  BalanceReqData({this.cardPAN});

  BalanceReqData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardPAN;
    return data;
  }
}

// Response

class CardBalanceResponse {
  GlobalResponse? globalResponse;
  BalanceData? data;

  CardBalanceResponse({this.globalResponse, this.data});

  CardBalanceResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? BalanceData.fromJson(json['Data']) : null;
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

class BalanceData {
  String? availableAmount;
  String? outstandingAmount;
  String? currency;

  BalanceData({this.availableAmount, this.outstandingAmount, this.currency});

  BalanceData.fromJson(Map<String, dynamic> json) {
    availableAmount = json['AvailableAmount'];
    outstandingAmount = json['OutstandingAmount'];
    currency = json['Currency'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AvailableAmount'] = availableAmount;
    data['OutstandingAmount'] = outstandingAmount;
    data['Currency'] = currency;
    return data;
  }
}
