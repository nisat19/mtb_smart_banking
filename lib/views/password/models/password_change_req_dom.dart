/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class PasswordChangeReqDom {
  GlobalRequest? globalRequest;
  PasswordChangeReqData? data;

  PasswordChangeReqDom({this.globalRequest, this.data});

  PasswordChangeReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? PasswordChangeReqData.fromJson(json['Data']) : null;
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

class PasswordChangeReqData {
  String? currentPassword;
  String? newPassword;
  String? confirmNewPassword;

  PasswordChangeReqData({this.currentPassword, this.newPassword, this.confirmNewPassword});

  PasswordChangeReqData.fromJson(Map<String, dynamic> json) {
    currentPassword = json['CurrentPassword'];
    newPassword = json['NewPassword'];
    confirmNewPassword = json['ConfirmNewPassword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CurrentPassword'] = currentPassword;
    data['NewPassword'] = newPassword;
    data['ConfirmNewPassword'] = confirmNewPassword;
    return data;
  }
}