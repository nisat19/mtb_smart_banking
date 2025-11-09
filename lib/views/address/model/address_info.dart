import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CustomerAddressInfoReq {
  GlobalRequest? globalRequest;
  AddressInfoData? data;

  CustomerAddressInfoReq({this.globalRequest, this.data});

  CustomerAddressInfoReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? AddressInfoData.fromJson(json['Data']) : null;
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

class AddressInfoData {
  String? stepperId;
  PresentAddress? presentAddress;
  PresentAddress? permanentAddress;
  PresentAddress? officeAddress;

  AddressInfoData(
      {this.stepperId,
      this.presentAddress,
      this.permanentAddress,
      this.officeAddress});

  AddressInfoData.fromJson(Map<String, dynamic> json) {
    stepperId = json['StepperId'];
    presentAddress = json['PresentAddress'] != null
        ? PresentAddress.fromJson(json['PresentAddress'])
        : null;
    permanentAddress = json['PermanentAddress'] != null
        ? PresentAddress.fromJson(json['PermanentAddress'])
        : null;
    officeAddress = json['OfficeAddress'] != null
        ? PresentAddress.fromJson(json['OfficeAddress'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['StepperId'] = stepperId;
    if (presentAddress != null) {
      data['PresentAddress'] = presentAddress!.toJson();
    }
    if (permanentAddress != null) {
      data['PermanentAddress'] = permanentAddress!.toJson();
    }
    if (officeAddress != null) {
      data['OfficeAddress'] = officeAddress!.toJson();
    }
    return data;
  }
}
