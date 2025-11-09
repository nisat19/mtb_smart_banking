import 'package:mtb_smart_banking/views/model/global_request.dart';

class AirportRequestStopReq {
  AirportRequestStopReqData? data;
  GlobalRequest? globalRequest;

  AirportRequestStopReq({this.data, this.globalRequest});

  AirportRequestStopReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? AirportRequestStopReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class AirportRequestStopReqData {
  String? id;
  String? reason;

  AirportRequestStopReqData({this.id, this.reason});

  AirportRequestStopReqData.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    reason = json['Reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Id'] = id;
    data['Reason'] = reason;
    return data;
  }
}
