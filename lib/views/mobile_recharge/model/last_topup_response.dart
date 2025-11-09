import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class LastTopupResponse {
  GlobalResponse? globalResponse;
  List<LastTopUpData>? data;

  LastTopupResponse({this.globalResponse, this.data});

  LastTopupResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <LastTopUpData>[];
      json['Data'].forEach((v) {
        data!.add(LastTopUpData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}



class LastTopUpData {
  String? mobileNo;
  String? name;

  LastTopUpData(
      {this.mobileNo,
      this.name,
});

  LastTopUpData.fromJson(Map<String, dynamic> json) {
    mobileNo = json['MobileNo'];
    name = json['Name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['MobileNo'] = mobileNo;
    data['Name'] = name;
    return data;
  }
}