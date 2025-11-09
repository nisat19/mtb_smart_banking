import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class NomineeInfoReq {
  GlobalRequest? globalRequest;
  NomineeInfoData? data;

  NomineeInfoReq({this.globalRequest, this.data});

  NomineeInfoReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? NomineeInfoData.fromJson(json['Data']) : null;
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

class NomineeInfoData {
  String? stepperId;
  NomineeInfo? nomineeInfo;
  List<Document>? document;

  NomineeInfoData(
      {this.stepperId, this.nomineeInfo, this.document});

  NomineeInfoData.fromJson(Map<String, dynamic> json) {
    stepperId = json['StepperId'];
    nomineeInfo = json['NomineeInfo'] != null
        ? NomineeInfo.fromJson(json['NomineeInfo'])
        : null;
    if (json['Document'] != null) {
      document = <Document>[];
      json['Document'].forEach((v) {
        document!.add(Document.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StepperId'] = stepperId;
    if (nomineeInfo != null) {
      data['NomineeInfo'] = nomineeInfo!.toJson();
    }
    if (document != null) {
      data['Document'] = document!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
