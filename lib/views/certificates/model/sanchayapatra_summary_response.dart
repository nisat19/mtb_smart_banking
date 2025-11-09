import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SanchayapatraSummaryResponse {
  GlobalResponse? globalResponse;
  List<SanchayapatraData>? data;

  SanchayapatraSummaryResponse({this.globalResponse, this.data});

  SanchayapatraSummaryResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <SanchayapatraData>[];
      json['Data'].forEach((v) {
        data!.add(SanchayapatraData.fromJson(v));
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




class SanchayapatraData {
  String? nid;
  String? finYear;
  String? docId;

  SanchayapatraData(
      {this.nid,
      this.finYear,
      this.docId
});

  SanchayapatraData.fromJson(Map<String, dynamic> json) {
    nid = json['Nid'];
    finYear = json['FinYear'];
    docId = json['DocId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Nid'] = nid;
    data['FinYear'] = finYear;
    data['DocId'] = docId;
    return data;
  }
}
