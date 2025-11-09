import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class VirtualCardTypeResp {
  GlobalResponse? globalResponse;
  VirtualCardTypeRespData? data;

  VirtualCardTypeResp({this.globalResponse, this.data});

  VirtualCardTypeResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? VirtualCardTypeRespData.fromJson(json['Data'])
        : null;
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

class VirtualCardTypeRespData {
  List<CardType>? cardType;
  // List<ProdType>? prodType;

  VirtualCardTypeRespData({this.cardType,});

  VirtualCardTypeRespData.fromJson(Map<String, dynamic> json) {
    if (json['cardType'] != null) {
      cardType = <CardType>[];
      json['cardType'].forEach((v) {
        cardType!.add(CardType.fromJson(v));
      });
    }
    // if (json['prodType'] != null) {
    //   prodType = <ProdType>[];
    //   json['prodType'].forEach((v) {
    //     prodType!.add(ProdType.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cardType != null) {
      data['cardType'] = cardType!.map((v) => v.toJson()).toList();
    }
    // if (prodType != null) {
    //   data['prodType'] = prodType!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class CardType {
  int? cardTypeId;
  String? cardTypeName;
  List<CardProducts>? cardProducts;

  CardType({this.cardTypeId, this.cardTypeName, this.cardProducts});

  CardType.fromJson(Map<String, dynamic> json) {
    cardTypeId = json['CardTypeId'];
    cardTypeName = json['CardTypeName'];
    if (json['CardProducts'] != null) {
      cardProducts = <CardProducts>[];
      json['CardProducts'].forEach((v) {
        cardProducts!.add(CardProducts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardTypeId'] = cardTypeId;
    data['CardTypeName'] = cardTypeName;
    if (cardProducts != null) {
      data['CardProducts'] = cardProducts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CardProducts {
  String? productTypeId;
  String? productName;

  CardProducts({this.productTypeId, this.productName});

  CardProducts.fromJson(Map<String, dynamic> json) {
    productTypeId = json['ProductTypeId'];
    productName = json['ProductName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProductTypeId'] = productTypeId;
    data['ProductName'] = productName;
    return data;
  }
}

// class ProdType {
//   int? productTypeId;
//   String? productName;

//   ProdType({this.productTypeId, this.productName});

//   ProdType.fromJson(Map<String, dynamic> json) {
//     productTypeId = json['ProductTypeId'];
//     productName = json['ProductName'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['ProductTypeId'] = productTypeId;
//     data['ProductName'] = productName;
//     return data;
//   }
// }

// Card Promotion Request

class CardPromotionReq {
  CardPromotionReqData? data;
  GlobalRequest? globalRequest;

  CardPromotionReq({this.data, this.globalRequest});

  CardPromotionReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? CardPromotionReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class CardPromotionReqData {
  CardPromotionReqCardType? cardType;
  CardPromotionReqCardType? productType;

  CardPromotionReqData({this.cardType, this.productType});

  CardPromotionReqData.fromJson(Map<String, dynamic> json) {
    cardType = json['CardType'] != null
        ? CardPromotionReqCardType.fromJson(json['CardType'])
        : null;
    productType = json['ProductType'] != null
        ? CardPromotionReqCardType.fromJson(json['ProductType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cardType != null) {
      data['CardType'] = cardType!.toJson();
    }
    if (productType != null) {
      data['ProductType'] = productType!.toJson();
    }
    return data;
  }
}

class CardPromotionReqCardType {
  String? id;

  CardPromotionReqCardType({this.id});

  CardPromotionReqCardType.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    return data;
  }
}

// Card Promotion Resp

class CardPromotionResp {
  GlobalResponse? globalResponse;
  CardPromotionRespData? data;

  CardPromotionResp({this.globalResponse, this.data});

  CardPromotionResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? CardPromotionRespData.fromJson(json['Data'])
        : null;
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

class CardPromotionRespData {
  CardPromotionRespCardType? cardType;
  CardPromotionRespProductType? productType;
  String? promoImageUrl;
  String? promoDesc;

  CardPromotionRespData(
      {this.cardType, this.productType, this.promoImageUrl, this.promoDesc});

  CardPromotionRespData.fromJson(Map<String, dynamic> json) {
    cardType = json['CardType'] != null
        ? CardPromotionRespCardType.fromJson(json['CardType'])
        : null;
    productType = json['ProductType'] != null
        ? CardPromotionRespProductType.fromJson(json['ProductType'])
        : null;
    promoImageUrl = json['PromoImageUrl'];
    promoDesc = json['PromoDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cardType != null) {
      data['CardType'] = cardType!.toJson();
    }
    if (productType != null) {
      data['ProductType'] = productType!.toJson();
    }
    data['PromoImageUrl'] = promoImageUrl;
    data['PromoDesc'] = promoDesc;
    return data;
  }
}

class CardPromotionRespCardType {
  String? id;
  String? cardName;
  String? description;

  CardPromotionRespCardType({this.id, this.cardName, this.description});

  CardPromotionRespCardType.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    cardName = json['CardName'];
    description = json['Description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['CardName'] = cardName;
    data['Description'] = description;
    return data;
  }
}

class CardPromotionRespProductType {
  String? id;
  String? productName;

  CardPromotionRespProductType({this.id, this.productName});

  CardPromotionRespProductType.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    productName = json['ProductName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['ProductName'] = productName;
    return data;
  }
}

// Customer Information

class VirtualCardCustomerReq {
  VirtualCardCustomerReqData? data;
  GlobalRequest? globalRequest;

  VirtualCardCustomerReq({this.data, this.globalRequest});

  VirtualCardCustomerReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? VirtualCardCustomerReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class VirtualCardCustomerReqData {
  String? acctNum;
  VirtualCardCustomerReqProductType? productType;

  VirtualCardCustomerReqData({this.acctNum, this.productType});

  VirtualCardCustomerReqData.fromJson(Map<String, dynamic> json) {
    acctNum = json['AcctNum'];
    productType = json['ProductType'] != null
        ? VirtualCardCustomerReqProductType.fromJson(json['ProductType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AcctNum'] = acctNum;
    if (productType != null) {
      data['ProductType'] = productType!.toJson();
    }
    return data;
  }
}

class VirtualCardCustomerReqProductType {
  String? id;

  VirtualCardCustomerReqProductType({this.id});

  VirtualCardCustomerReqProductType.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    return data;
  }
}

// Customer Information Resp

class VirtualCardCustomerRes {
  GlobalResponse? globalResponse;
  VirtualCardCustomerResData? data;

  VirtualCardCustomerRes({this.globalResponse, this.data});

  VirtualCardCustomerRes.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? VirtualCardCustomerResData.fromJson(json['Data'])
        : null;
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

class VirtualCardCustomerResData {
  String? phone;
  String? fullName;
  String? fatherName;
  String? motherName;
  String? spouseName;
  String? permanentAddress1;
  String? permanentAddress2;
  String? presentAddress1;
  String? presentAddress2;
  String? mobile;
  String? businessMobile;
  String? nidNum;
  String? homeBranchCode;
  String? district;
  String? accStatus;
  String? dtOfBirth;
  String? dob;
  String? gender;
  String? maritalStatus;
  String? email;
  String? ibAcctTypeId;
  String? customerCode;
  String? customerCIF;
  String? accName;
  String? accSubType;
  String? productName;
  String? accNo;
  String? custTyp;

  VirtualCardCustomerResData(
      {this.phone,
      this.fullName,
      this.fatherName,
      this.motherName,
      this.spouseName,
      this.permanentAddress1,
      this.permanentAddress2,
      this.presentAddress1,
      this.presentAddress2,
      this.mobile,
      this.businessMobile,
      this.nidNum,
      this.homeBranchCode,
      this.district,
      this.accStatus,
      this.dtOfBirth,
      this.dob,
      this.gender,
      this.maritalStatus,
      this.email,
      this.ibAcctTypeId,
      this.customerCode,
      this.customerCIF,
      this.accName,
      this.accSubType,
      this.productName,
      this.accNo,
      this.custTyp});

  VirtualCardCustomerResData.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    fullName = json['fullName'];
    fatherName = json['fatherName'];
    motherName = json['motherName'];
    spouseName = json['spouseName'];
    permanentAddress1 = json['permanentAddress1'];
    permanentAddress2 = json['permanentAddress2'];
    presentAddress1 = json['presentAddress1'];
    presentAddress2 = json['presentAddress2'];
    mobile = json['mobile'];
    businessMobile = json['businessMobile'];
    nidNum = json['nidNum'];
    homeBranchCode = json['homeBranchCode'];
    district = json['district'];
    accStatus = json['accStatus'];
    dtOfBirth = json['dtOfBirth'];
    dob = json['dob'];
    gender = json['gender'];
    maritalStatus = json['maritalStatus'];
    email = json['email'];
    ibAcctTypeId = json['IbAcctTypeId'];
    customerCode = json['CustomerCode'];
    customerCIF = json['customerCIF'];
    accName = json['accName'];
    accSubType = json['accSubType'];
    productName = json['productName'];
    accNo = json['accNo'];
    custTyp = json['custTyp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone'] = phone;
    data['fullName'] = fullName;
    data['fatherName'] = fatherName;
    data['motherName'] = motherName;
    data['spouseName'] = spouseName;
    data['permanentAddress1'] = permanentAddress1;
    data['permanentAddress2'] = permanentAddress2;
    data['presentAddress1'] = presentAddress1;
    data['presentAddress2'] = presentAddress2;
    data['mobile'] = mobile;
    data['businessMobile'] = businessMobile;
    data['nidNum'] = nidNum;
    data['homeBranchCode'] = homeBranchCode;
    data['district'] = district;
    data['accStatus'] = accStatus;
    data['dtOfBirth'] = dtOfBirth;
    data['dob'] = dob;
    data['gender'] = gender;
    data['maritalStatus'] = maritalStatus;
    data['email'] = email;
    data['IbAcctTypeId'] = ibAcctTypeId;
    data['CustomerCode'] = customerCode;
    data['customerCIF'] = customerCIF;
    data['accName'] = accName;
    data['accSubType'] = accSubType;
    data['productName'] = productName;
    data['accNo'] = accNo;
    data['custTyp'] = custTyp;
    return data;
  }
}

// Create Virtual Card

class CreateVirtualCardReq {
  CreateVirtualCardReqData? data;
  GlobalRequest? globalRequest;

  CreateVirtualCardReq({this.data, this.globalRequest});

  CreateVirtualCardReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? CreateVirtualCardReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class CreateVirtualCardReqData {
  String? acctNum;
  CreateVirtualCardReqDetails? details;
  OtpInfo? otpInfo;

  CreateVirtualCardReqData({this.acctNum, this.details, this.otpInfo});

  CreateVirtualCardReqData.fromJson(Map<String, dynamic> json) {
    acctNum = json['AcctNum'];
    details = json['Details'] != null
        ? CreateVirtualCardReqDetails.fromJson(json['Details'])
        : null;
    otpInfo =
        json['OtpInfo'] != null ? OtpInfo.fromJson(json['OtpInfo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AcctNum'] = acctNum;
    if (details != null) {
      data['Details'] = details!.toJson();
    }
    if (otpInfo != null) {
      data['OtpInfo'] = otpInfo!.toJson();
    }
    return data;
  }
}

class CreateVirtualCardReqDetails {
  CreateVirtualCardReqCardType? cardType;
  String? customerCode;
  String? emailId;
  String? ibAcctTypeId;
  String? mobileNum;
  String? nameOnCard;
  CreateVirtualCardReqCardType? productType;

  CreateVirtualCardReqDetails(
      {this.cardType,
      this.customerCode,
      this.emailId,
      this.ibAcctTypeId,
      this.mobileNum,
      this.nameOnCard,
      this.productType});

  CreateVirtualCardReqDetails.fromJson(Map<String, dynamic> json) {
    cardType = json['CardType'] != null
        ? CreateVirtualCardReqCardType.fromJson(json['CardType'])
        : null;
    customerCode = json['CustomerCode'];
    emailId = json['EmailId'];
    ibAcctTypeId = json['IbAcctTypeId'];
    mobileNum = json['MobileNum'];
    nameOnCard = json['NameOnCard'];
    productType = json['ProductType'] != null
        ? CreateVirtualCardReqCardType.fromJson(json['ProductType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (cardType != null) {
      data['CardType'] = cardType!.toJson();
    }
    data['CustomerCode'] = customerCode;
    data['EmailId'] = emailId;
    data['IbAcctTypeId'] = ibAcctTypeId;
    data['MobileNum'] = mobileNum;
    data['NameOnCard'] = nameOnCard;
    if (productType != null) {
      data['ProductType'] = productType!.toJson();
    }
    return data;
  }
}

class CreateVirtualCardReqCardType {
  String? id;

  CreateVirtualCardReqCardType({this.id});

  CreateVirtualCardReqCardType.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    return data;
  }
}

class OtpInfo {
  String? oTPGenerationReferenceCode;
  String? purpose;
  String? userOTPValue;

  OtpInfo({this.oTPGenerationReferenceCode, this.purpose, this.userOTPValue});

  OtpInfo.fromJson(Map<String, dynamic> json) {
    oTPGenerationReferenceCode = json['OTPGenerationReferenceCode'];
    purpose = json['Purpose'];
    userOTPValue = json['UserOTPValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPGenerationReferenceCode'] = oTPGenerationReferenceCode;
    data['Purpose'] = purpose;
    data['UserOTPValue'] = userOTPValue;
    return data;
  }
}

// V Card List

class VirtualCardListResp {
  GlobalResponse? globalResponse;
  List<VirtualCardListRespData>? data;

  VirtualCardListResp({this.globalResponse, this.data});

  VirtualCardListResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <VirtualCardListRespData>[];
      json['Data'].forEach((v) {
        data!.add(VirtualCardListRespData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VirtualCardListRespData {
  String? nameOnCard;
  String? cardNum;
  String? clientId;
  String? status;
  String? cvv;
  String? expDate;
  String? cardTypeId;
  String? prodTypeId;
  String? cardVendor;

  VirtualCardListRespData(
      {this.nameOnCard,
      this.cardNum,
      this.clientId,
      this.status,
      this.cvv,
      this.expDate,
      this.cardTypeId,
      this.prodTypeId,
      this.cardVendor});

  VirtualCardListRespData.fromJson(Map<String, dynamic> json) {
    nameOnCard = json['NameOnCard'];
    cardNum = json['CardNum'];
    clientId = json['ClientId'];
    status = json['Status'];
    cvv = json['Cvv'];
    expDate = json['ExpDate'];
    cardTypeId = json['CardTypeId'];
    prodTypeId = json['ProdTypeId'];
    cardVendor = json['CardVendor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['NameOnCard'] = nameOnCard;
    data['CardNum'] = cardNum;
    data['ClientId'] = clientId;
    data['Status'] = status;
    data['Cvv'] = cvv;
    data['ExpDate'] = expDate;
    data['CardTypeId'] = cardTypeId;
    data['ProdTypeId'] = prodTypeId;
    data['CardVendor'] = cardVendor;
    return data;
  }
}

// Card Details

class VirtualCardDetailReq {
  VirtualCardDetailReqData? data;
  GlobalRequest? globalRequest;

  VirtualCardDetailReq({this.data, this.globalRequest});

  VirtualCardDetailReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? VirtualCardDetailReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class VirtualCardDetailReqData {
  String? cardNum;
  String? clientId;
  String? pin;
  String? rePin;

  VirtualCardDetailReqData({this.cardNum, this.clientId, this.pin, this.rePin});

  VirtualCardDetailReqData.fromJson(Map<String, dynamic> json) {
    cardNum = json['CardNum'];
    clientId = json['ClientId'];
    pin = json['Pin'];
    rePin = json['RePin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardNum'] = cardNum;
    data['ClientId'] = clientId;
    data['Pin'] = pin;
    data['RePin'] = rePin;
    return data;
  }
}

//

class VirtualCardDetailResp {
  GlobalResponse? globalResponse;
  VirtualCardListRespData? data;

  VirtualCardDetailResp({this.globalResponse, this.data});

  VirtualCardDetailResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? VirtualCardListRespData.fromJson(json['Data'])
        : null;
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

// Change PIN REQ

class VirtualCardPinReq {
  VirtualCardPinReqData? data;
  GlobalRequest? globalRequest;

  VirtualCardPinReq({this.data, this.globalRequest});

  VirtualCardPinReq.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null
        ? VirtualCardPinReqData.fromJson(json['Data'])
        : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class VirtualCardPinReqData {
  VirtualCardPinReqDetails? details;
  OtpInfo? otpInfo;

  VirtualCardPinReqData({this.details, this.otpInfo});

  VirtualCardPinReqData.fromJson(Map<String, dynamic> json) {
    details = json['Details'] != null
        ? VirtualCardPinReqDetails.fromJson(json['Details'])
        : null;
    otpInfo =
        json['OtpInfo'] != null ? OtpInfo.fromJson(json['OtpInfo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (details != null) {
      data['Details'] = details!.toJson();
    }
    if (otpInfo != null) {
      data['OtpInfo'] = otpInfo!.toJson();
    }
    return data;
  }
}

class VirtualCardPinReqDetails {
  String? cardNum;
  String? clientId;
  String? pin;
  String? rePin;

  VirtualCardPinReqDetails(
      {this.cardNum,
      this.clientId,
      this.pin,
      this.rePin,
      required customerCode});

  VirtualCardPinReqDetails.fromJson(Map<String, dynamic> json) {
    cardNum = json['CardNum'];
    clientId = json['ClientId'];
    pin = json['Pin'];
    rePin = json['RePin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardNum'] = cardNum;
    data['ClientId'] = clientId;
    data['Pin'] = pin;
    data['RePin'] = rePin;
    return data;
  }
}

class VirtualCardPinReqOtpInfo {
  String? oTPGenerationReferenceCode;
  String? purpose;
  String? userOTPValue;

  VirtualCardPinReqOtpInfo(
      {this.oTPGenerationReferenceCode, this.purpose, this.userOTPValue});

  VirtualCardPinReqOtpInfo.fromJson(Map<String, dynamic> json) {
    oTPGenerationReferenceCode = json['OTPGenerationReferenceCode'];
    purpose = json['Purpose'];
    userOTPValue = json['UserOTPValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPGenerationReferenceCode'] = oTPGenerationReferenceCode;
    data['Purpose'] = purpose;
    data['UserOTPValue'] = userOTPValue;
    return data;
  }
}

//

class CreateVirtualCardResp {
  GlobalResponse? globalResponse;
  CreateVirtualCardRespData? data;

  CreateVirtualCardResp({this.globalResponse, this.data});

  CreateVirtualCardResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? CreateVirtualCardRespData.fromJson(json['Data'])
        : null;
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

class CreateVirtualCardRespData {
  String? cardPan;
  String? cardClientId;

  CreateVirtualCardRespData({this.cardPan, this.cardClientId});

  CreateVirtualCardRespData.fromJson(Map<String, dynamic> json) {
    cardPan = json['cardPan'];
    cardClientId = json['cardClientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cardPan'] = cardPan;
    data['cardClientId'] = cardClientId;
    return data;
  }
}

// Virtual Card Activate

class VirtualCardActiveReq {
  GlobalRequest? globalRequest;
  VirtualCardActiveReqData? data;

  VirtualCardActiveReq({this.globalRequest, this.data});

  VirtualCardActiveReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? VirtualCardActiveReqData.fromJson(json['Data'])
        : null;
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

class VirtualCardActiveReqData {
  Details? details;
  OtpInfo? otpInfo;

  VirtualCardActiveReqData({this.details, this.otpInfo});

  VirtualCardActiveReqData.fromJson(Map<String, dynamic> json) {
    details =
        json['Details'] != null ? Details.fromJson(json['Details']) : null;
    otpInfo =
        json['OtpInfo'] != null ? OtpInfo.fromJson(json['OtpInfo']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (details != null) {
      data['Details'] = details!.toJson();
    }
    if (otpInfo != null) {
      data['OtpInfo'] = otpInfo!.toJson();
    }
    return data;
  }
}

class Details {
  String? cardNum;
  String? customerCode;

  Details({this.cardNum, this.customerCode});

  Details.fromJson(Map<String, dynamic> json) {
    cardNum = json['CardNum'];
    customerCode = json['CustomerCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardNum'] = cardNum;
    data['CustomerCode'] = customerCode;
    return data;
  }
}
