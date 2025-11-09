import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardOfferReq {
  GlobalRequest? globalRequest;
  CardOfferReqData? data;

  CardOfferReq({this.globalRequest, this.data});

  CardOfferReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? CardOfferReqData.fromJson(json['Data']) : null;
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

class CardOfferReqData {
  String? screenType;

  CardOfferReqData({this.screenType});

  CardOfferReqData.fromJson(Map<String, dynamic> json) {
    screenType = json['ScreenType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ScreenType'] = screenType;
    return data;
  }
}

// Resp
class CardOfferResp {
  GlobalResponse? globalResponse;
  CardOfferRespData? data;

  CardOfferResp({this.globalResponse, this.data});

  CardOfferResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data =
        json['Data'] != null ? CardOfferRespData.fromJson(json['Data']) : null;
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

class CardOfferRespData {
  String? viewport;
  List<Offers>? offers;

  CardOfferRespData({this.viewport, this.offers});

  CardOfferRespData.fromJson(Map<String, dynamic> json) {
    viewport = json['Viewport'];
    if (json['Offers'] != null) {
      offers = <Offers>[];
      json['Offers'].forEach((v) {
        offers!.add(Offers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Viewport'] = viewport;
    if (offers != null) {
      data['Offers'] = offers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Offers {
  int? iD;
  String? image;
  String? link;
  String? name;
  String? ratio;

  Offers({this.iD, this.image, this.link, this.name, this.ratio});

  Offers.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    image = json['Image'];
    link = json['Link'];
    name = json['Name'];
    ratio = json['Ratio'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['Image'] = image;
    data['Link'] = link;
    data['Name'] = name;
    data['Ratio'] = ratio;
    return data;
  }
}
