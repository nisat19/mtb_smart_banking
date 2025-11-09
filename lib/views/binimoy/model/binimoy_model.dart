import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BinimoyUserExistResp {
  GlobalResponse? globalResponse;
  BinimoyUserExistRespData? data;

  BinimoyUserExistResp({this.globalResponse, this.data});

  BinimoyUserExistResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? BinimoyUserExistRespData.fromJson(json['Data'])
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

class BinimoyUserExistRespData {
  bool? isDeviceRegisterd;
  String? binimoyVid;
  String? binimoyMobileNo;

  BinimoyUserExistRespData(
      {this.isDeviceRegisterd, this.binimoyVid, this.binimoyMobileNo});

  BinimoyUserExistRespData.fromJson(Map<String, dynamic> json) {
    isDeviceRegisterd = json['IsDeviceRegisterd'];
    binimoyVid = json['BinimoyVid'];
    binimoyMobileNo = json['BinimoyMobileNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsDeviceRegisterd'] = isDeviceRegisterd;
    data['BinimoyVid'] = binimoyVid;
    data['BinimoyMobileNo'] = binimoyMobileNo;
    return data;
  }
}

// Device Registration
class BinimoyDeviceRegReq {
  String? amount;
  String? deviceID;
  GlobalRequest? globalRequest;
  String? iP;
  String? latitude;
  String? longitude;
  String? mobileNo;
  String? randomNo;
  String? receiverVID;
  String? requestTypeId;
  String? userVID;

  BinimoyDeviceRegReq(
      {this.amount,
      this.deviceID,
      this.globalRequest,
      this.iP,
      this.latitude,
      this.longitude,
      this.mobileNo,
      this.randomNo,
      this.receiverVID,
      this.requestTypeId,
      this.userVID});

  BinimoyDeviceRegReq.fromJson(Map<String, dynamic> json) {
    amount = json['Amount'];
    deviceID = json['DeviceID'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    iP = json['IP'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    mobileNo = json['MobileNo'];
    randomNo = json['RandomNo'];
    receiverVID = json['ReceiverVID'];
    requestTypeId = json['RequestTypeId'];
    userVID = json['UserVID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Amount'] = amount;
    data['DeviceID'] = deviceID;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['IP'] = iP;
    data['Latitude'] = latitude;
    data['Longitude'] = longitude;
    data['MobileNo'] = mobileNo;
    data['RandomNo'] = randomNo;
    data['ReceiverVID'] = receiverVID;
    data['RequestTypeId'] = requestTypeId;
    data['UserVID'] = userVID;
    return data;
  }
}

// Device Registration Response
class BinimoyDeviceRegResp {
  GlobalResponse? globalResponse;
  String? iDTPRequestType;
  String? iDTPTemplateString;

  BinimoyDeviceRegResp(
      {this.globalResponse, this.iDTPRequestType, this.iDTPTemplateString});

  BinimoyDeviceRegResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    iDTPRequestType = json['IDTPRequestType'];
    iDTPTemplateString = json['IDTPTemplateString'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['IDTPRequestType'] = iDTPRequestType;
    data['IDTPTemplateString'] = iDTPTemplateString;
    return data;
  }
}

// Device Registration
class DeviceRegistrationReq {
  String? deviceId;
  String? iDTPVirtualId;
  GlobalRequest? globalRequest;

  DeviceRegistrationReq(
      {this.deviceId, this.iDTPVirtualId, this.globalRequest});

  DeviceRegistrationReq.fromJson(Map<String, dynamic> json) {
    deviceId = json['DeviceId'];
    iDTPVirtualId = json['IDTPVirtualId'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DeviceId'] = deviceId;
    data['IDTPVirtualId'] = iDTPVirtualId;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class DeviceRegistrationResp {
  String? executionMessage;
  bool? isValid;

  DeviceRegistrationResp({this.executionMessage, this.isValid});

  DeviceRegistrationResp.fromJson(Map<String, dynamic> json) {
    executionMessage = json['ExecutionMessage'];
    isValid = json['IsValid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ExecutionMessage'] = executionMessage;
    data['IsValid'] = isValid;
    return data;
  }
}

// Hisotry

class BinimoyTransHistoryReq {
  String? fromDate;
  GlobalRequest? globalRequest;
  String? serviceCode;
  String? toDate;

  BinimoyTransHistoryReq(
      {this.fromDate, this.globalRequest, this.serviceCode, this.toDate});

  BinimoyTransHistoryReq.fromJson(Map<String, dynamic> json) {
    fromDate = json['FromDate'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceCode = json['ServiceCode'];
    toDate = json['ToDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FromDate'] = fromDate;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceCode'] = serviceCode;
    data['ToDate'] = toDate;
    return data;
  }
}

class BinimoyTransHistoryResp {
  GlobalResponse? globalResponse;
  Null transactionHistoryService;
  List<TransctionHistory>? transctionHistory;

  BinimoyTransHistoryResp(
      {this.globalResponse,
      this.transactionHistoryService,
      this.transctionHistory});

  BinimoyTransHistoryResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    transactionHistoryService = json['TransactionHistoryService'];
    if (json['TransctionHistory'] != null) {
      transctionHistory = <TransctionHistory>[];
      json['TransctionHistory'].forEach((v) {
        transctionHistory!.add(TransctionHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['TransactionHistoryService'] = transactionHistoryService;
    if (transctionHistory != null) {
      data['TransctionHistory'] =
          transctionHistory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TransctionHistory {
  String? beneficiaryName;
  String? cashFlow;
  String? expiryDateTime;
  String? fromAccountNo;
  String? receiverID;
  String? reference;
  String? remark;
  String? requestDateTime;
  String? senderID;
  String? toAccountNo;
  String? transactionAmount;
  String? transactionDate;
  String? transactionFee;
  String? transactionId;
  String? transactionStatus;
  String? transactionType;
  String? transactionVAT;

  TransctionHistory(
      {this.beneficiaryName,
      this.cashFlow,
      this.expiryDateTime,
      this.fromAccountNo,
      this.receiverID,
      this.reference,
      this.remark,
      this.requestDateTime,
      this.senderID,
      this.toAccountNo,
      this.transactionAmount,
      this.transactionDate,
      this.transactionFee,
      this.transactionId,
      this.transactionStatus,
      this.transactionType,
      this.transactionVAT});

  TransctionHistory.fromJson(Map<String, dynamic> json) {
    beneficiaryName = json['BeneficiaryName'];
    cashFlow = json['CashFlow'];
    expiryDateTime = json['ExpiryDateTime'];
    fromAccountNo = json['FromAccountNo'];
    receiverID = json['ReceiverID'];
    reference = json['Reference'];
    remark = json['Remark'];
    requestDateTime = json['RequestDateTime'];
    senderID = json['SenderID'];
    toAccountNo = json['ToAccountNo'];
    transactionAmount = json['TransactionAmount'];
    transactionDate = json['TransactionDate'];
    transactionFee = json['TransactionFee'];
    transactionId = json['TransactionId'];
    transactionStatus = json['TransactionStatus'];
    transactionType = json['TransactionType'];
    transactionVAT = json['TransactionVAT'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryName'] = beneficiaryName;
    data['CashFlow'] = cashFlow;
    data['ExpiryDateTime'] = expiryDateTime;
    data['FromAccountNo'] = fromAccountNo;
    data['ReceiverID'] = receiverID;
    data['Reference'] = reference;
    data['Remark'] = remark;
    data['RequestDateTime'] = requestDateTime;
    data['SenderID'] = senderID;
    data['ToAccountNo'] = toAccountNo;
    data['TransactionAmount'] = transactionAmount;
    data['TransactionDate'] = transactionDate;
    data['TransactionFee'] = transactionFee;
    data['TransactionId'] = transactionId;
    data['TransactionStatus'] = transactionStatus;
    data['TransactionType'] = transactionType;
    data['TransactionVAT'] = transactionVAT;
    return data;
  }
}

// Acocunt Details
class BinimoyAccountDetaiResp {
  GlobalResponse? globalResponse;
  BinimoyAccountDetaiRespData? data;

  BinimoyAccountDetaiResp({this.globalResponse, this.data});

  BinimoyAccountDetaiResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? BinimoyAccountDetaiRespData.fromJson(json['Data'])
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

class BinimoyAccountDetaiRespData {
  String? fullName;
  String? fatherName;
  String? motherName;
  String? gender;
  String? dateOfBirth;
  String? maritalStatus;
  String? district;
  String? address1;
  String? address2;
  String? homeBrunchNumber;
  String? mobileNumber;
  String? nIDNumber;
  String? tIN;
  String? email;
  String? alias;

  BinimoyAccountDetaiRespData(
      {this.fullName,
      this.fatherName,
      this.motherName,
      this.gender,
      this.dateOfBirth,
      this.maritalStatus,
      this.district,
      this.address1,
      this.address2,
      this.homeBrunchNumber,
      this.mobileNumber,
      this.nIDNumber,
      this.tIN,
      this.email,
      this.alias});

  BinimoyAccountDetaiRespData.fromJson(Map<String, dynamic> json) {
    fullName = json['FullName'];
    fatherName = json['FatherName'];
    motherName = json['MotherName'];
    gender = json['Gender'];
    dateOfBirth = json['DateOfBirth'];
    maritalStatus = json['MaritalStatus'];
    district = json['District'];
    address1 = json['Address1'];
    address2 = json['Address2'];
    homeBrunchNumber = json['HomeBrunchNumber'];
    mobileNumber = json['MobileNumber'];
    nIDNumber = json['NIDNumber'];
    tIN = json['TIN'];
    email = json['Email'];
    alias = json['Alias'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FullName'] = fullName;
    data['FatherName'] = fatherName;
    data['MotherName'] = motherName;
    data['Gender'] = gender;
    data['DateOfBirth'] = dateOfBirth;
    data['MaritalStatus'] = maritalStatus;
    data['District'] = district;
    data['Address1'] = address1;
    data['Address2'] = address2;
    data['HomeBrunchNumber'] = homeBrunchNumber;
    data['MobileNumber'] = mobileNumber;
    data['NIDNumber'] = nIDNumber;
    data['TIN'] = tIN;
    data['Email'] = email;
    data['Alias'] = alias;
    return data;
  }
}

// Existing use registration
class AddExitingBinimoyReq {
  GlobalRequest? globalRequest;
  AddExitingBinimoyReqData? data;

  AddExitingBinimoyReq({this.globalRequest, this.data});

  AddExitingBinimoyReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AddExitingBinimoyReqData.fromJson(json['Data'])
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

class AddExitingBinimoyReqData {
  String? accountNo;
  String? mobileNo;
  String? virtualId;
  String? deviceSignature;
  String? alias;
  OTPServiceVerification? oTPServiceVerification;

  AddExitingBinimoyReqData(
      {this.accountNo,
      this.mobileNo,
      this.virtualId,
      this.deviceSignature,
      this.alias,
      this.oTPServiceVerification});

  AddExitingBinimoyReqData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    mobileNo = json['MobileNo'];
    virtualId = json['VirtualId'];
    deviceSignature = json['DeviceSignature'];
    alias = json['Alias'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['MobileNo'] = mobileNo;
    data['VirtualId'] = virtualId;
    data['DeviceSignature'] = deviceSignature;
    data['Alias'] = alias;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

// Response

class AddExitingIDTPRespModel {
  GlobalResponse? globalResponse;
  String? responseCode;

  AddExitingIDTPRespModel({this.globalResponse, this.responseCode});

  AddExitingIDTPRespModel.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    responseCode = json['ResponseCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['ResponseCode'] = responseCode;
    return data;
  }
}

// Chceck MFS

class CheckValidMFSReq {
  GlobalRequest? globalRequest;
  CheckValidMFSReqData? data;
  String? serviceType;

  CheckValidMFSReq({this.globalRequest, this.data, this.serviceType});

  CheckValidMFSReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CheckValidMFSReqData.fromJson(json['Data'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class CheckValidMFSReqData {
  BinimoyBeneficiaryRequestModel? beneficiaryRequestModel;

  CheckValidMFSReqData({this.beneficiaryRequestModel});

  CheckValidMFSReqData.fromJson(Map<String, dynamic> json) {
    beneficiaryRequestModel = json['BeneficiaryRequestModel'] != null
        ? BinimoyBeneficiaryRequestModel.fromJson(
            json['BeneficiaryRequestModel'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (beneficiaryRequestModel != null) {
      data['BeneficiaryRequestModel'] = beneficiaryRequestModel!.toJson();
    }
    return data;
  }
}

class BinimoyBeneficiaryRequestModel {
  String? beneficiaryFor;
  String? beneficiaryAccountNo;

  BinimoyBeneficiaryRequestModel(
      {this.beneficiaryFor, this.beneficiaryAccountNo});

  BinimoyBeneficiaryRequestModel.fromJson(Map<String, dynamic> json) {
    beneficiaryFor = json['BeneficiaryFor'];
    beneficiaryAccountNo = json['BeneficiaryAccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BeneficiaryFor'] = beneficiaryFor;
    data['BeneficiaryAccountNo'] = beneficiaryAccountNo;
    return data;
  }
}

// Response

class CheckValidMFSResp {
  bool? isValid;
  String? executionMessage;

  CheckValidMFSResp({this.isValid, this.executionMessage});

  CheckValidMFSResp.fromJson(Map<String, dynamic> json) {
    isValid = json['IsValid'];
    executionMessage = json['ExecutionMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['IsValid'] = isValid;
    data['ExecutionMessage'] = executionMessage;
    return data;
  }
}

// Reset PIN

class BinimoyResetPINResp {
  GlobalResponse? globalResponse;
  String? iDTPCode;
  String? iDTPMessage;
  String? iDTPPin;

  BinimoyResetPINResp(
      {this.globalResponse, this.iDTPCode, this.iDTPMessage, this.iDTPPin});

  BinimoyResetPINResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    iDTPCode = json['IDTPCode'];
    iDTPMessage = json['IDTPMessage'];
    iDTPPin = json['IDTPPin'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['IDTPCode'] = iDTPCode;
    data['IDTPMessage'] = iDTPMessage;
    data['IDTPPin'] = iDTPPin;
    return data;
  }
}

// Change PIN
class BinimoyChangePINReq {
  String? deviceId;
  String? virtualId;
  GlobalRequest? globalRequest;
  OTPServiceVerification? oTPServiceVerification;

  BinimoyChangePINReq(
      {this.deviceId,
      this.virtualId,
      this.globalRequest,
      this.oTPServiceVerification});

  BinimoyChangePINReq.fromJson(Map<String, dynamic> json) {
    deviceId = json['DeviceId'];
    virtualId = json['VirtualId'];
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['DeviceId'] = deviceId;
    data['VirtualId'] = virtualId;
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

class BinimoyChangePINResp {
  String? executionMessage;
  bool? isValid;

  BinimoyChangePINResp({this.executionMessage, this.isValid});

  BinimoyChangePINResp.fromJson(Map<String, dynamic> json) {
    executionMessage = json['ExecutionMessage'];
    isValid = json['IsValid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ExecutionMessage'] = executionMessage;
    data['IsValid'] = isValid;
    return data;
  }
}

// Register

class CreateBinimoyReq {
  GlobalRequest? globalRequest;
  CreateBinimoyReqData? data;

  CreateBinimoyReq({this.globalRequest, this.data});

  CreateBinimoyReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CreateBinimoyReqData.fromJson(json['Data'])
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

class CreateBinimoyReqData {
  String? accountNo;
  String? mobileNo;
  String? virtualId;
  String? deviceSignature;
  String? alias;
  String? district;
  OTPServiceVerification? oTPServiceVerification;

  CreateBinimoyReqData(
      {this.accountNo,
      this.mobileNo,
      this.virtualId,
      this.deviceSignature,
      this.alias,
      this.district,
      this.oTPServiceVerification});

  CreateBinimoyReqData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    mobileNo = json['MobileNo'];
    virtualId = json['VirtualId'];
    deviceSignature = json['DeviceSignature'];
    alias = json['Alias'];
    district = json['District'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNo'] = accountNo;
    data['MobileNo'] = mobileNo;
    data['VirtualId'] = virtualId;
    data['DeviceSignature'] = deviceSignature;
    data['Alias'] = alias;
    data['District'] = district;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

// Profile Details

class BinimoyProfileDetaiResp {
  GlobalResponse? globalResponse;
  BinimoyProfileDetaiRespData? data;

  BinimoyProfileDetaiResp({this.globalResponse, this.data});

  BinimoyProfileDetaiResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? BinimoyProfileDetaiRespData.fromJson(json['Data'])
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

class BinimoyProfileDetaiRespData {
  String? fullName;
  String? fatherName;
  String? motherName;
  String? virtualID;
  String? addressLine1;
  String? addressLine2;
  String? district;
  String? postalCode;
  String? contactNo;
  String? email;
  String? nID;
  String? tIN;
  String? dateOfBirth;

  BinimoyProfileDetaiRespData(
      {this.fullName,
      this.fatherName,
      this.motherName,
      this.virtualID,
      this.addressLine1,
      this.addressLine2,
      this.district,
      this.postalCode,
      this.contactNo,
      this.email,
      this.nID,
      this.tIN,
      this.dateOfBirth});

  BinimoyProfileDetaiRespData.fromJson(Map<String, dynamic> json) {
    fullName = json['FullName'];
    fatherName = json['FatherName'];
    motherName = json['MotherName'];
    virtualID = json['VirtualID'];
    addressLine1 = json['AddressLine1'];
    addressLine2 = json['AddressLine2'];
    district = json['District'];
    postalCode = json['PostalCode'];
    contactNo = json['ContactNo'];
    email = json['Email'];
    nID = json['NID'];
    tIN = json['TIN'];
    dateOfBirth = json['DateOfBirth'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FullName'] = fullName;
    data['FatherName'] = fatherName;
    data['MotherName'] = motherName;
    data['VirtualID'] = virtualID;
    data['AddressLine1'] = addressLine1;
    data['AddressLine2'] = addressLine2;
    data['District'] = district;
    data['PostalCode'] = postalCode;
    data['ContactNo'] = contactNo;
    data['Email'] = email;
    data['NID'] = nID;
    data['TIN'] = tIN;
    data['DateOfBirth'] = dateOfBirth;
    return data;
  }
}
