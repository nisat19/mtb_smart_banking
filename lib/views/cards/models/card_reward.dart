import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardRewardReq {
  GlobalRequest? globalRequest;
  CardRewardReqData? data;

  CardRewardReq({this.globalRequest, this.data});

  CardRewardReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? CardRewardReqData.fromJson(json['Data']) : null;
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

class CardRewardReqData {
  String? clientId;
  String? cardPan;

  CardRewardReqData({this.clientId, this.cardPan});

  CardRewardReqData.fromJson(Map<String, dynamic> json) {
    clientId = json['ClientId'];
    cardPan = json['CardPAN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ClientId'] = clientId;
    data['CardPAN'] = cardPan;
    return data;
  }
}

// Response Data

class CardRewardRes {
  GlobalResponse? globalResponse;
  RewardResData? data;

  CardRewardRes({this.globalResponse, this.data});

  CardRewardRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? RewardResData.fromJson(json['Data']) : null;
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

class RewardResData {
  int? bonusPoints;
  int? earnedPoints;
  int? purchasePoints;
  int? redeemedPoints;
  int? expiredPoints;
  int? pointBalance;

  RewardResData(
      {this.bonusPoints,
      this.earnedPoints,
      this.purchasePoints,
      this.redeemedPoints,
      this.expiredPoints,
      this.pointBalance});

  RewardResData.fromJson(Map<String, dynamic> json) {
    bonusPoints = json['BonusPoints'];
    earnedPoints = json['EarnedPoints'];
    purchasePoints = json['PurchasePoints'];
    redeemedPoints = json['RedeemedPoints'];
    expiredPoints = json['ExpiredPoints'];
    pointBalance = json['PointBalance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BonusPoints'] = bonusPoints;
    data['EarnedPoints'] = earnedPoints;
    data['PurchasePoints'] = purchasePoints;
    data['RedeemedPoints'] = redeemedPoints;
    data['ExpiredPoints'] = expiredPoints;
    data['PointBalance'] = pointBalance;
    return data;
  }
}
