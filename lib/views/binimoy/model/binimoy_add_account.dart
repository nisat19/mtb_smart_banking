/*
 * Created on Sun Jan 13 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';

class BinimoyAddAccount {
  String? accountNo;
  String? deviceID;
  String? isFIDefaultDebitAccount;
  String? isGlobalDefaultCreditAccount;
  String? isGlobalDefaultRTPAccount;

  GlobalRequest? globalRequest;

  BinimoyAddAccount(
      {this.accountNo,
      this.deviceID,
      this.isFIDefaultDebitAccount,
      this.isGlobalDefaultCreditAccount,
      this.isGlobalDefaultRTPAccount,
      this.globalRequest});

  BinimoyAddAccount.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    deviceID = json['DeviceId'];
    isFIDefaultDebitAccount = json['IsFIDefaultDebitAccount'];
    isGlobalDefaultCreditAccount = json['isGlobalDefaultCreditAccount'];
    isGlobalDefaultRTPAccount = json['IsGlobalDefaultRTPAccount'];

    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['DeviceId'] = deviceID;
    data['IsFIDefaultDebitAccount'] = isFIDefaultDebitAccount;
    data['isGlobalDefaultCreditAccount'] = isGlobalDefaultCreditAccount;
    data['IsGlobalDefaultRTPAccount'] = isGlobalDefaultRTPAccount;

    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}
