import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class OtherInfoResp {
  GlobalResponse? globalResponse;
  OtherInfoRespData? data;

  OtherInfoResp({this.globalResponse, this.data});

  OtherInfoResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? OtherInfoRespData.fromJson(json['Data']) : null;
  }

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

class OtherInfoRespData {
  String? uSResidentYN;
  String? uSCitizenYN;
  String? uSGreenCardYN;
  String? uSAddressYN;
  String? uSGrantedAuthorityYN;
  String? uSReceivedPaymentYN;

  OtherInfoRespData(
      {this.uSResidentYN,
      this.uSCitizenYN,
      this.uSGreenCardYN,
      this.uSAddressYN,
      this.uSGrantedAuthorityYN,
      this.uSReceivedPaymentYN});

  OtherInfoRespData.fromJson(Map<String, dynamic> json) {
    uSResidentYN = json['USResidentYN'];
    uSCitizenYN = json['USCitizenYN'];
    uSGreenCardYN = json['USGreenCardYN'];
    uSAddressYN = json['USAddressYN'];
    uSGrantedAuthorityYN = json['USGrantedAuthorityYN'];
    uSReceivedPaymentYN = json['USReceivedPaymentYN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['USResidentYN'] = uSResidentYN;
    data['USCitizenYN'] = uSCitizenYN;
    data['USGreenCardYN'] = uSGreenCardYN;
    data['USAddressYN'] = uSAddressYN;
    data['USGrantedAuthorityYN'] = uSGrantedAuthorityYN;
    data['USReceivedPaymentYN'] = uSReceivedPaymentYN;
    return data;
  }
}
