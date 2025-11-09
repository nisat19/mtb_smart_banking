import 'package:mtb_smart_banking/views/model/global_request.dart';

class CardOfferMerchantListRequestDom {
  CardOfferMerchantListRequestData? data;
  GlobalRequest? globalRequest;

  CardOfferMerchantListRequestDom({this.data, this.globalRequest});

  CardOfferMerchantListRequestDom.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? CardOfferMerchantListRequestData.fromJson(json['Data']) : null;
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

class CardOfferMerchantListRequestData {
  String? merchantId;
  String? parentCategory;

  CardOfferMerchantListRequestData({this.merchantId, this.parentCategory});

  CardOfferMerchantListRequestData.fromJson(Map<String, dynamic> json) {
    merchantId = json['MerchantId'];
    parentCategory = json['ParentCategory'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['MerchantId'] = merchantId;
    data['ParentCategory'] = parentCategory;
    return data;
  }
}