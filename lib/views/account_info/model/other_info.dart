import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CustomerOtherInfoReq {
  GlobalRequest? globalRequest;
  OtherInfoData? data;

  CustomerOtherInfoReq({this.globalRequest, this.data});

  CustomerOtherInfoReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? OtherInfoData.fromJson(json['Data']) : null;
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

class OtherInfoData {
  String? stepperId;
  OtherInfo? otherInfoModel;

  OtherInfoData({this.stepperId, this.otherInfoModel});

  OtherInfoData.fromJson(Map<String, dynamic> json) {
    stepperId = json['StepperId'];
    otherInfoModel = json['OtherInfoModel'] != null
        ? OtherInfo.fromJson(json['OtherInfoModel'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StepperId'] = stepperId;
    if (otherInfoModel != null) {
      data['OtherInfoModel'] = otherInfoModel!.toJson();
    }
    return data;
  }
}
