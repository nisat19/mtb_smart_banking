import 'package:mtb_smart_banking/views/model/global_request.dart';

class ProfileImageUpdReq {
  GlobalRequest? globalRequest;
  ProfileImageUpdReqData? data;

  ProfileImageUpdReq({this.globalRequest, this.data});

  ProfileImageUpdReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ProfileImageUpdReqData.fromJson(json['Data'])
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

class ProfileImageUpdReqData {
  String? profileImage;
  String? theme;

  ProfileImageUpdReqData({this.profileImage, this.theme});

  ProfileImageUpdReqData.fromJson(Map<String, dynamic> json) {
    profileImage = json['ProfileImage'];
    theme = json['Theme'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProfileImage'] = profileImage;
    data['Theme'] = theme;
    return data;
  }
}
