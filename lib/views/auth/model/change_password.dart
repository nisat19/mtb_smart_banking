import 'package:mtb_smart_banking/views/model/global_request.dart';

class ChangePasswordReq {
  GlobalRequest? globalRequest;
  ChangePasswordReqData? data;

  ChangePasswordReq({this.globalRequest, this.data});

  ChangePasswordReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? ChangePasswordReqData.fromJson(json['Data']) : null;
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


class ChangePasswordReqData {
  String? handle;
  String? newPassword;
  String? oldPassword;

  ChangePasswordReqData({this.handle, this.newPassword, this.oldPassword});

  ChangePasswordReqData.fromJson(Map<String, dynamic> json) {
    handle = json['Handle'];
    newPassword = json['NewPassword'];
    oldPassword = json['OldPassword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Handle'] = handle;
    data['NewPassword'] = newPassword;
    data['OldPassword'] = oldPassword;
    return data;
  }
}
