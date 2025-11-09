import 'package:mtb_smart_banking/views/model/global_request.dart';

class CardTapBalanceRequest {
  String? balanceFor;
  GlobalRequest? globalRequest;
  String? moduleType;

  CardTapBalanceRequest({this.balanceFor, this.globalRequest, this.moduleType});

  CardTapBalanceRequest.fromJson(Map<String, dynamic> json) {
    balanceFor = json['BalanceFor'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    moduleType = json['ModuleType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BalanceFor'] = balanceFor;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ModuleType'] = moduleType;
    return data;
  }
}

// Card Balance Response

class CardTapBalanceResponse {
  String? availableAmount;
  String? currency;
  String? responseMessage;

  CardTapBalanceResponse(
      {this.availableAmount, this.currency, this.responseMessage});

  CardTapBalanceResponse.fromJson(Map<String, dynamic> json) {
    availableAmount = json['AvailableAmount'];
    currency = json['Currency'];
    responseMessage = json['responseMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AvailableAmount'] = availableAmount;
    data['Currency'] = currency;
    data['responseMessage'] = responseMessage;
    return data;
  }
}
