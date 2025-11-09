/*
 * Created on Sun Jan 12 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BinimoyUserModel {
  String? accountNumber;
  String? addressOne;
  String? addressTwo;
  String? customerName;
  String? dateOfBirth;
  String? dateOfIncorporation;
  String? deviceID;
  String? district;
  String? email;
  String? financialInstitution;
  GlobalResponse? globalResponse;
  String? iDTPVirtualID;
  String? latitude;
  String? longitude;
  String? mobileNo;
  String? nid;
  String? nickName;
  String? requestedVirtualID;
  String? routingNo;
  String? swiftCode;
  String? tin;

  BinimoyUserModel({
    this.accountNumber,
    this.addressOne,
    this.addressTwo,
    this.customerName,
    this.dateOfBirth,
    this.dateOfIncorporation,
    this.deviceID,
    this.district,
    this.email,
    this.financialInstitution,
    this.globalResponse,
    this.iDTPVirtualID,
    this.latitude,
    this.longitude,
    this.mobileNo,
    this.nid,
    this.nickName,
    this.requestedVirtualID,
    this.routingNo,
    this.swiftCode,
    this.tin,
  });

  BinimoyUserModel.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    addressOne = json['AddressOne'];
    addressTwo = json['AddressTwo'];
    customerName = json['CustomerName'];
    dateOfBirth = json['DateOfBirth'];
    dateOfIncorporation = json['DateOfIncorporation'];
    deviceID = json['Device_ID'];
    district = json['District'];
    email = json['Email'];
    financialInstitution = json['FinancialInstitution'];
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    iDTPVirtualID = json['IDTPVirtualID'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    mobileNo = json['MobileNo'];
    nid = json['NID'];
    nickName = json['NickName'];
    requestedVirtualID = json['RequestedVirtualID'];
    routingNo = json['RoutingNo'];
    swiftCode = json['SwiftCode'];
    tin = json['TIN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AccountNumber'] = accountNumber;
    data['AddressOne'] = addressOne;
    data['AddressTwo'] = addressTwo;
    data['CustomerName'] = customerName;
    data['DateOfBirth'] = dateOfBirth;
    data['DateOfIncorporation'] = dateOfIncorporation;
    data['Device_ID'] = deviceID;
    data['District'] = district;
    data['Email'] = email;
    data['FinancialInstitution'] = financialInstitution;
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    data['IDTPVirtualID'] = iDTPVirtualID;
    data['Latitude'] = latitude;
    data['Longitude'] = longitude;
    data['MobileNo'] = mobileNo;
    data['NID'] = nid;
    data['NickName'] = nickName;
    data['RequestedVirtualID'] = requestedVirtualID;
    data['RoutingNo'] = routingNo;
    data['SwiftCode'] = swiftCode;
    data['TIN'] = tin;
    return data;
  }
}
