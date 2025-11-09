/*
 * Created on Sun Jan 14 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BinimoySetDefaultAccountRequest {
  String? accountNo;
  String? changeType;
  GlobalRequest? globalRequest;

  BinimoySetDefaultAccountRequest(
      {this.accountNo, this.changeType, this.globalRequest});

  BinimoySetDefaultAccountRequest.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    changeType = json['ChangeType'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['ChangeType'] = changeType;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

//response is BinimoySetDefaultAccountResponse


class BinimoySetDefaultAccountResponse {
  GlobalResponse? globalResponse;
  String? iDTPCode;
  String? iDTPMessage;
  String? accountNo;

  BinimoySetDefaultAccountResponse(
      {this.globalResponse, this.iDTPCode, this.iDTPMessage, this.accountNo});

  BinimoySetDefaultAccountResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    iDTPCode = json['IDTPCode'];
    iDTPMessage = json['IDTPMessage'];
    accountNo = json['AccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['IDTPCode'] = iDTPCode;
    data['IDTPMessage'] = iDTPMessage;
    data['AccountNo'] = accountNo;
    return data;
  }
}
