/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

/*Get Card charge with balance request DOM by Md Arifur Rahaman on 2th Nov 2023*/
class GetCardServiceChargeRequestDOM {
  GlobalRequest globalRequest;
  GetCardServiceChargeRequestData data;

  GetCardServiceChargeRequestDOM({
    required this.globalRequest,
    required this.data,
  });

  factory GetCardServiceChargeRequestDOM.fromJson(Map<String, dynamic> json) =>
      GetCardServiceChargeRequestDOM(
        globalRequest: GlobalRequest.fromJson(json["GlobalRequest"]),
        data: GetCardServiceChargeRequestData.fromJson(json["Data"]),
      );

  Map<String, dynamic> toJson() => {
        "GlobalRequest": globalRequest.toJson(),
        "Data": data.toJson(),
      };
}

class GetCardServiceChargeRequestData {
  String transactionType;
  String maskedCard;
  String productBin;
  String cardAccountNumber;
  String amount;

  GetCardServiceChargeRequestData({
    required this.transactionType,
    required this.maskedCard,
    required this.productBin,
    required this.cardAccountNumber,
    required this.amount,
  });

  factory GetCardServiceChargeRequestData.fromJson(Map<String, dynamic> json) =>
      GetCardServiceChargeRequestData(
        transactionType: json["TransactionType"],
        maskedCard: json["MaskedCard"],
        productBin: json["ProductBin"],
        cardAccountNumber: json["CardAccountNumber"],
        amount: json["Amount"],
      );

  Map<String, dynamic> toJson() => {
        "TransactionType": transactionType,
        "MaskedCard": maskedCard,
        "ProductBin": productBin,
        "CardAccountNumber": cardAccountNumber,
        "Amount": amount,
      };
}

/*Get Card service Charge by Md Arifur Rahaman on 2th Nov 2023*/
class GetCardServiceChargeResponseDOM {
  GlobalResponse globalResponse;
  GetCardServiceChargeResponseData? data;

  GetCardServiceChargeResponseDOM({
    required this.globalResponse,
    required this.data,
  });

  factory GetCardServiceChargeResponseDOM.fromJson(Map<String, dynamic> json) =>
      GetCardServiceChargeResponseDOM(
        globalResponse: GlobalResponse.fromJson(json["GlobalResponse"]),
        data: json["Data"] == null
            ? null
            : GetCardServiceChargeResponseData.fromJson(json["Data"]),
      );

  Map<String, dynamic> toJson() => {
        "GlobalResponse": globalResponse.toJson(),
        "Data": data?.toJson(),
      };
}

class GetCardServiceChargeResponseData {
  String? availableBalance;
  bool? isChargeAllowed;
  bool? isVatAllowed;
  String? chargePercentage;
  String? vatPercentage;
  String? minChargeAmount;

  GetCardServiceChargeResponseData({
    required this.availableBalance,
    required this.isChargeAllowed,
    required this.isVatAllowed,
    required this.chargePercentage,
    required this.vatPercentage,
    required this.minChargeAmount,
  });

  factory GetCardServiceChargeResponseData.fromJson(
          Map<String, dynamic> json) =>
      GetCardServiceChargeResponseData(
        availableBalance: json["AvailableBalance"],
        isChargeAllowed: json["IsChargeAllowed"],
        isVatAllowed: json["IsVatAllowed"],
        chargePercentage: json["ChargePercentage"],
        vatPercentage: json["VatPercentage"],
        minChargeAmount: json["MinChargeAmount"],
      );

  Map<String, dynamic> toJson() => {
        "AvailableBalance": availableBalance,
        "IsChargeAllowed": isChargeAllowed,
        "IsVatAllowed": isVatAllowed,
        "ChargePercentage": chargePercentage,
        "VatPercentage": vatPercentage,
        "MinChargeAmount": minChargeAmount,
      };
}
