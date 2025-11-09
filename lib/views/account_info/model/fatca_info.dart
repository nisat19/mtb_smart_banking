import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CustomerFATCAReq {
  GlobalRequest? globalRequest;
  FATCAData? data;

  CustomerFATCAReq({this.globalRequest, this.data});

  CustomerFATCAReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? FATCAData.fromJson(json['Data']) : null;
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

class FATCAData {
  String? stepperId;
  FatcaInfo? fatcaInfo;

  FATCAData({this.stepperId, this.fatcaInfo});

  FATCAData.fromJson(Map<String, dynamic> json) {
    stepperId = json['StepperId'];
    fatcaInfo = json['FatcaInfo'] != null
        ? FatcaInfo.fromJson(json['FatcaInfo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StepperId'] = stepperId;
    if (fatcaInfo != null) {
      data['FatcaInfo'] = fatcaInfo!.toJson();
    }
    return data;
  }
}
