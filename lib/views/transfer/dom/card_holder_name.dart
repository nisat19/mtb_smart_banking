/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


//Card Holder Name New IBMW New Service Request DOM
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardHolderNameNewRequestDOM {
  GlobalRequest? globalRequest;
  late CardHolderNameNewResquestData data;

  CardHolderNameNewRequestDOM({this.globalRequest, required this.data});

  CardHolderNameNewRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = CardHolderNameNewResquestData.fromJson(json['Data']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['Data'] = this.data.toJson();
    return data;
  }
}

class CardHolderNameNewResquestData {
  late String cardNo;
  late String bankType;

  CardHolderNameNewResquestData({required this.cardNo, this.bankType = 'OWN'});

  CardHolderNameNewResquestData.fromJson(Map<String, dynamic> json) {
    cardNo = json['CardPAN'];
    bankType = json['BankType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardNo;
    data['BankType'] = bankType;
    return data;
  }
}

//Card Holder Name new Service IBMW Response
class CardHolderNameNewResponsetDOM {
  late GlobalResponse globalResponse;
  CardHolderNameNewResponsetData? data;

  CardHolderNameNewResponsetDOM({required this.globalResponse, this.data});

  CardHolderNameNewResponsetDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
    data = json['Data'] != null ? CardHolderNameNewResponsetData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse.toJson();
      if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class CardHolderNameNewResponsetData {
 String? bankId;
  String? bankCode;
  String? bankName;
  String? currency;
  String? cardType;
  String? cardProduct;
  String? nameOnCard;
  String? cardStatus;
  String? clientId;
  String? mobile;
  String? email;
  String? accountNumber;

  CardHolderNameNewResponsetData(
      {this.bankId,
      this.bankCode,
      this.bankName,
      this.currency,
      this.cardType,
      this.cardProduct,
      this.nameOnCard,
      this.cardStatus,
      this.clientId,
      this.mobile,
      this.email,
      this.accountNumber});

  CardHolderNameNewResponsetData.fromJson(Map<String, dynamic> json) {
    bankId = json['BankId'];
    bankCode = json['BankCode'];
    bankName = json['BankName'];
    currency = json['Currency'];
    cardType = json['CardType'];
    cardProduct = json['CardProduct'];
    nameOnCard = json['NameOnCard'];
    cardStatus = json['CardStatus'];
    clientId = json['ClientId'];
    mobile = json['Mobile'];
    email = json['Email'];
    accountNumber = json['AccountNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BankId'] = bankId;
    data['BankCode'] = bankCode;
    data['BankName'] = bankName;
    data['Currency'] = currency;
    data['CardType'] = cardType;
    data['CardProduct'] = cardProduct;
    data['NameOnCard'] = nameOnCard;
    data['CardStatus'] = cardStatus;
    data['ClientId'] = clientId;
    data['Mobile'] = mobile;
    data['Email'] = email;
    data['AccountNumber'] = accountNumber;
    return data;
  }
}