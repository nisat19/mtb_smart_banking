import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class OTPResponse {
  GlobalResponse? globalResponse;
  Data? data;

  OTPResponse({this.globalResponse, this.data});

  factory OTPResponse.fromJson(Map<String, dynamic> json) => OTPResponse(
      globalResponse: json['GlobalResponse'] != null
          ? GlobalResponse.fromJson(json['GlobalResponse'])
          : null,
      data: json['Data'] != null ? Data.fromJson(json['Data']) : null);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? oTPReferenceCode;
  String? score;

  Data({this.oTPReferenceCode, this.score});

  factory Data.fromJson(Map<String, dynamic> json) =>
      Data(oTPReferenceCode: json['OTPReferenceCode'], score: json['score']);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['score'] = score;
    return data;
  }
}
