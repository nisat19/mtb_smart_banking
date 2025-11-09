/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class UsdCurrencyRateResDom {
  String? equivalentBDTAmount;
  GlobalResponse? globalResponse;

  UsdCurrencyRateResDom({this.equivalentBDTAmount, this.globalResponse});

  UsdCurrencyRateResDom.fromJson(Map<String, dynamic> json) {
    equivalentBDTAmount = json['EquivalentBDTAmount'];
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['EquivalentBDTAmount'] = equivalentBDTAmount;
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    return data;
  }
}
