
/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class LoanFdrDpsResponseDOM {
  GlobalResponse? globalResponse;
  LoanFdrDpsResponseData? data;

  LoanFdrDpsResponseDOM({this.globalResponse, this.data});

  LoanFdrDpsResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? LoanFdrDpsResponseData.fromJson(json['Data']) : null;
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

class LoanFdrDpsResponseData {
  String? ticketNo;
  String? notes;

  LoanFdrDpsResponseData({this.ticketNo, this.notes});

  LoanFdrDpsResponseData.fromJson(Map<String, dynamic> json) {
    ticketNo = json['TicketNo'];
    notes = json['Notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TicketNo'] = ticketNo;
    data['Notes'] = notes;
    return data;
  }
}