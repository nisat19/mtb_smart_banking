/*
 * Created on Sun Jan 13 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BinimoyDefaultAccount {
  String? defaultCrAc;
  String? defaultDrAc;
  String? defaultRtpAc;
  String? idtpcode;
  String? idtpMessage;
  late GlobalResponse? globalResponse;

  BinimoyDefaultAccount(
      {this.defaultCrAc,
      this.defaultDrAc,
      this.defaultRtpAc,
      this.idtpcode,
      this.idtpMessage,
      this.globalResponse});

  BinimoyDefaultAccount.fromJson(Map<String, dynamic> json) {
    defaultCrAc = json['DefaultCRAccount'];
    defaultDrAc = json['DefaultDRAccount'];
    defaultRtpAc = json['DefaultRTPReceivingFI'];
    idtpcode = json['IDTPCode'];
    idtpMessage = json['IDTPMessage'];

    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
    data['DefaultCRAccount'] = defaultCrAc;
    data['DefaultDRAccount'] = defaultDrAc;
    data['DefaultRTPReceivingFI'] = defaultRtpAc;
    data['IDTPCode'] = idtpcode;
    data['IDTPMessage'] = idtpMessage;
    return data;
  }
}
