class CheckSessionReq {
  String? mobilesession;
  String? userid;

  CheckSessionReq({this.mobilesession, this.userid});

  CheckSessionReq.fromJson(Map<String, dynamic> json) {
    mobilesession = json['mobilesession'];
    userid = json['userid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mobilesession'] = mobilesession;
    data['userid'] = userid;
    return data;
  }
}

class CheckSessionRes {
  String? checkSessionAndroidResult;

  CheckSessionRes({this.checkSessionAndroidResult});

  CheckSessionRes.fromJson(Map<String, dynamic> json) {
    checkSessionAndroidResult = json['CheckSession_androidResult'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CheckSession_androidResult'] = checkSessionAndroidResult;
    return data;
  }
}
