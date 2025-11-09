/*
 * Created on Tue Dec 24 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class AirportServiceRequestFinal {
  GlobalRequest? globalRequest;
  AirportServiceRequestFinalData? data;

  AirportServiceRequestFinal({this.globalRequest, this.data});

  AirportServiceRequestFinal.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? AirportServiceRequestFinalData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class AirportServiceRequestFinalData {
  String? cardNo;
  String? departureDate;
  String? pickupTime;
  String? flightNo;
  String? airline;
  String? country;
  String? totalPerson;
  String? totalLuggage;
  String? vehicleType;
  String? pickupAddress;
  String? scannedTicket;
  String? status;
  String? serviceType;
  String? contentType;
  String? statusId;
  String? idStr;
  String? flightDate;
  String? flightTime;
  String? arrivalOrDeparatureDate;
  String? arrivalOrDeparatureTime;
  String? reportingDate;
  String? reportingTime;
  OTPServiceVerification? otpServiceVerification;

  AirportServiceRequestFinalData(
      {this.cardNo,
      this.departureDate,
      this.pickupTime,
      this.flightNo,
      this.airline,
      this.country,
      this.totalPerson,
      this.totalLuggage,
      this.vehicleType,
      this.pickupAddress,
      this.scannedTicket,
      this.status,
      this.serviceType,
      this.contentType,
      this.statusId,
      this.idStr,
      this.flightDate,
      this.flightTime,
      this.arrivalOrDeparatureDate,
      this.arrivalOrDeparatureTime,
      this.reportingDate,
      this.reportingTime,
      this.otpServiceVerification});

  AirportServiceRequestFinalData.fromJson(Map<String, dynamic> json) {
    cardNo = json['CardNo'];
    departureDate = json['DepartureDate'];
    pickupTime = json['PickupTime'];
    flightNo = json['FlightNo'];
    airline = json['Airline'];
    country = json['Country'];
    totalLuggage = json['TotalLuggage'];
    totalPerson = json['TotalPerson'];
    totalLuggage = json['TotalLuggage'];
    vehicleType = json['VehicleType'];
    pickupAddress = json['PickupAddress'];
    scannedTicket = json['ScannedTicket'];
    status = json['Status'];
    serviceType = json['ServiceType'];
    contentType = json['ContentType'];
    statusId = json['StatusId'];
    idStr = json['Id'];
    flightDate = json['FlightDate'];
    flightTime = json['FlightTime'];
    arrivalOrDeparatureDate = json['ArrivalOrDeparatureDate'];
    arrivalOrDeparatureTime = json['ArrivalOrDeparatureTime'];
    otpServiceVerification = json['OTPServiceVerification'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CardNo'] = cardNo;
    data['DepartureDate'] = departureDate;
    data['PickupTime'] = pickupTime;
    data['FlightNo'] = flightNo;
    data['PickupTime'] = pickupTime;
    data['FlightNo'] = flightNo;
    data['Airline'] = airline;
    data['Country'] = country;
    data['TotalPerson'] = totalPerson;
    data['TotalLuggage'] = totalLuggage;
    data['VehicleType'] = vehicleType;
    data['PickupAddress'] = pickupAddress;
    data['ScannedTicket'] = scannedTicket;
    data['ContentType'] = contentType;
    data['Status'] = status;
    data['StatusId'] = statusId;
    data['FlightDate'] = flightDate;
    data['FlightTime'] = flightTime;
    data['OTPServiceVerification'] = otpServiceVerification;
    data['ArrivalOrDeparatureDate'] = arrivalOrDeparatureDate;
    data['ArrivalOrDeparatureTime'] = arrivalOrDeparatureTime;
    data['ReportingDate'] = reportingDate;
    data['ReportingTime'] = reportingTime;
    data['ServiceType'] = serviceType;
    return data;
  }
}
