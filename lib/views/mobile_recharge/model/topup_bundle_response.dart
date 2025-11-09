import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class TopupBundleResponse {
  GlobalResponse? globalResponse;
  RechargeBundleData? data;

  TopupBundleResponse({this.globalResponse, this.data});

  TopupBundleResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ?  RechargeBundleData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}


class RechargeBundleData {
  List<BundleObject>? minute;
  List<BundleObject>? callRate;
  List<BundleObject>? internet;
  List<BundleObject>? bundle;

  RechargeBundleData({this.minute, this.callRate, this.internet, this.bundle});

  RechargeBundleData.fromJson(Map<String, dynamic> json) {
    if (json['Minute'] != null) {
      minute = <BundleObject>[];
      json['Minute'].forEach((v) {
        minute!.add( BundleObject.fromJson(v));
      });
    }
    if (json['CallRate'] != null) {
      callRate = <BundleObject>[];
      json['CallRate'].forEach((v) {
        callRate!.add( BundleObject.fromJson(v));
      });
    }
    if (json['Internet'] != null) {
      internet = <BundleObject>[];
      json['Internet'].forEach((v) {
        internet!.add( BundleObject.fromJson(v));
      });
    }
    if (json['Bundle'] != null) {
      bundle = <BundleObject>[];
      json['Bundle'].forEach((v) {
        bundle!.add( BundleObject.fromJson(v));
      });
    }
  }



  //bool get isNotEmpty => null;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (minute != null) {
      data['Minute'] = minute!.map((v) => v.toJson()).toList();
    }
    if (callRate != null) {
      data['CallRate'] = callRate!.map((v) => v.toJson()).toList();
    }
    if (internet != null) {
      data['Internet'] = internet!.map((v) => v.toJson()).toList();
    }
    if (bundle != null) {
      data['Bundle'] = bundle!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BundleObject {
  String? callrate;
  String? internet;
  String? minutes;
  String? sMS;
  String? connection;
  String? offerType;
  String? operatorName;
  String? amount;
  String? isPopular;
  String? offerDescription;
  String? offerTitle;
  String? offerValidity;
  String? offerValiditySeconds;
  String? priority;

  BundleObject(
      {this.callrate,
      this.internet,
      this.minutes,
      this.sMS,
      this.connection,
      this.offerType,
      this.operatorName,
      this.amount,
      this.isPopular,
      this.offerDescription,
      this.offerTitle,
      this.offerValidity,
      this.offerValiditySeconds,
      this.priority});

  BundleObject.fromJson(Map<String, dynamic> json) {
    callrate = json['Callrate'];
    internet = json['Internet'];
    minutes = json['Minutes'];
    sMS = json['SMS'];
    connection = json['Connection'];
    offerType = json['OfferType'];
    operatorName = json['OperatorName'];
    amount = json['Amount'];
    isPopular = json['IsPopular'];
    offerDescription = json['OfferDescription'];
    offerTitle = json['OfferTitle'];
    offerValidity = json['OfferValidity'];
    offerValiditySeconds = json['OfferValiditySeconds'];
    priority = json['Priority'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Callrate'] = callrate;
    data['Internet'] = internet;
    data['Minutes'] = minutes;
    data['SMS'] = sMS;
    data['Connection'] = connection;
    data['OfferType'] = offerType;
    data['OperatorName'] = operatorName;
    data['Amount'] = amount;
    data['IsPopular'] = isPopular;
    data['OfferDescription'] = offerDescription;
    data['OfferTitle'] = offerTitle;
    data['OfferValidity'] = offerValidity;
    data['OfferValiditySeconds'] = offerValiditySeconds;
    data['Priority'] = priority;
    return data;
  }
}