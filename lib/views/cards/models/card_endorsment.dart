import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardEndorsementRequest {
  GlobalRequest? globalRequest;
  CardEndorsementReqData? data;

  CardEndorsementRequest({this.globalRequest, this.data});

  CardEndorsementRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? CardEndorsementReqData.fromJson(json['Data']) : null;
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

class CardEndorsementReqData {
  String? cardPAN;
  String? clientId;

  CardEndorsementReqData({this.cardPAN, this.clientId});

  CardEndorsementReqData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
    clientId = json['ClientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardPAN;
    data['ClientId'] = clientId;
    return data;
  }
}


// Response
class CardEndorsementResponse {
  GlobalResponse? globalResponse;
  CardEndorsementData? data;

  CardEndorsementResponse({this.globalResponse, this.data});

  CardEndorsementResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? CardEndorsementData.fromJson(json['Data']) : null;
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

class CardEndorsementData {
  String? endorsmentLimit;
  String? endorsmentExpiryDate;
  String? passportExpiryDate;
  String? passportIssueDate;
  String? passportNo;
  String? status;

  CardEndorsementData(
      {this.endorsmentLimit,
      this.endorsmentExpiryDate,
      this.passportExpiryDate,
      this.passportIssueDate,
      this.passportNo,
      this.status});

  CardEndorsementData.fromJson(Map<String, dynamic> json) {
    endorsmentLimit = json['EndorsmentLimit'];
    endorsmentExpiryDate = json['EndorsmentExpiryDate'];
    passportExpiryDate = json['PassportExpiryDate'];
    passportIssueDate = json['PassportIssueDate'];
    passportNo = json['PassportNo'];
    status = json['Status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['EndorsmentLimit'] = endorsmentLimit;
    data['EndorsmentExpiryDate'] = endorsmentExpiryDate;
    data['PassportExpiryDate'] = passportExpiryDate;
    data['PassportIssueDate'] = passportIssueDate;
    data['PassportNo'] = passportNo;
    data['Status'] = status;
    return data;
  }
}

