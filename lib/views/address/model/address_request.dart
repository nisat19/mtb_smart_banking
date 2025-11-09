import 'package:mtb_smart_banking/views/model/global_request.dart';

class DivisionRequest {
  GlobalRequest? globalRequest;
  DivisionRequestData? data;

  DivisionRequest({this.globalRequest, this.data});

  factory DivisionRequest.fromJson(Map<String, dynamic> json) {
    return DivisionRequest(
        globalRequest: json['GlobalRequest'] != null
            ? GlobalRequest.fromJson(json['GlobalRequest'])
            : null,
        data: json['Data'] != null
            ? DivisionRequestData.fromJson(json['Data'])
            : null);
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

class DivisionRequestData {
  String? cbsType;

  DivisionRequestData({this.cbsType});

  factory DivisionRequestData.fromJson(Map<String, dynamic> json) {
    return DivisionRequestData(cbsType: json['CbsType']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CbsType'] = cbsType;
    return data;
  }
}

class DistrictRequest {
  GlobalRequest? globalRequest;
  DistrictRequestData? data;

  DistrictRequest({this.globalRequest, this.data});

  DistrictRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? DistrictRequestData.fromJson(json['Data'])
        : null;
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

class DistrictRequestData {
  String? cbsType;
  String? divCode;

  DistrictRequestData({this.cbsType, this.divCode});

  DistrictRequestData.fromJson(Map<String, dynamic> json) {
    cbsType = json['CbsType'];
    divCode = json['DivCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CbsType'] = cbsType;
    data['DivCode'] = divCode;
    return data;
  }
}

class ThanaRequest {
  GlobalRequest? globalRequest;
  ThanaRequestData? data;

  ThanaRequest({this.globalRequest, this.data});

  ThanaRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? ThanaRequestData.fromJson(json['Data']) : null;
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

class ThanaRequestData {
  String? cbsType;
  String? distCode;

  ThanaRequestData({this.cbsType, this.distCode});

  ThanaRequestData.fromJson(Map<String, dynamic> json) {
    cbsType = json['CbsType'];
    distCode = json['DistCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CbsType'] = cbsType;
    data['DistCode'] = distCode;
    return data;
  }
}

class PostRequest {
  GlobalRequest? globalRequest;
  PostRequestData? data;

  PostRequest({this.globalRequest, this.data});

  PostRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? PostRequestData.fromJson(json['Data']) : null;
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

class PostRequestData {
  String? cbsType;
  String? thanaCode;

  PostRequestData({this.cbsType, this.thanaCode});

  PostRequestData.fromJson(Map<String, dynamic> json) {
    cbsType = json['CbsType'];
    thanaCode = json['ThanaCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CbsType'] = cbsType;
    data['ThanaCode'] = thanaCode;
    return data;
  }
}
