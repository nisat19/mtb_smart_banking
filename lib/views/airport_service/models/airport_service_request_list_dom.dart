/*
 * Created on Wed Dec 11 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AirportServiceRequestListResponseDom {
  GlobalResponse? globalResponse;
  AirportServiceRequestListResponseData? data;

  AirportServiceRequestListResponseDom({this.globalResponse, this.data});

  AirportServiceRequestListResponseDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? AirportServiceRequestListResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class AirportServiceRequestListResponseData {
  List<AirportRequestSummary>? summary;
  List<String>? cancelReasons;

  AirportServiceRequestListResponseData({this.summary, this.cancelReasons});

  AirportServiceRequestListResponseData.fromJson(Map<String, dynamic> json) {
    if (json['Summary'] != null) {
      summary = <AirportRequestSummary>[];
      json['Summary'].forEach((v) {
        summary!.add(AirportRequestSummary.fromJson(v));
      });
    }
    cancelReasons = json['CancelReasons'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (summary != null) {
      data['Summary'] = summary!.map((v) => v.toJson()).toList();
    }
    data['CancelReasons'] = cancelReasons;
    return data;
  }
}

class AirportRequestSummary {
  String? id;
  String? cardNo;
  String? serviceType;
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
  String? contentType;
  String? status;
  String? statusId;
  String? flightDate;
  String? flightTime;
  String? oTPServiceVerification;
  String? arrivalOrDeparatureDate;
  String? arrivalOrDeparatureTime;
  String? reportingDate;
  String? reportingTime;

  AirportRequestSummary(
      {this.id,
      this.cardNo,
      this.serviceType,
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
      this.contentType,
      this.status,
      this.statusId,
      this.flightDate,
      this.flightTime,
      this.oTPServiceVerification,
      this.arrivalOrDeparatureDate,
      this.arrivalOrDeparatureTime,
      this.reportingDate,
      this.reportingTime});

  AirportRequestSummary.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    cardNo = json['CardNo'];
    serviceType = json['ServiceType'];
    departureDate = json['DepartureDate'];
    pickupTime = json['PickupTime'];
    flightNo = json['FlightNo'];
    airline = json['Airline'];
    country = json['Country'];
    totalPerson = json['TotalPerson'];
    totalLuggage = json['TotalLuggage'];
    vehicleType = json['VehicleType'];
    pickupAddress = json['PickupAddress'];
    scannedTicket = json['ScannedTicket'];
    contentType = json['ContentType'];
    status = json['Status'];
    statusId = json['StatusId'];
    flightDate = json['FlightDate'];
    flightTime = json['FlightTime'];
    oTPServiceVerification = json['OTPServiceVerification'];
    arrivalOrDeparatureDate = json['ArrivalOrDeparatureDate'];
    arrivalOrDeparatureTime = json['ArrivalOrDeparatureTime'];
    reportingDate = json['ReportingDate'];
    reportingTime = json['ReportingTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = id;
    data['CardNo'] = cardNo;
    data['ServiceType'] = serviceType;
    data['DepartureDate'] = departureDate;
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
    data['OTPServiceVerification'] = oTPServiceVerification;
    data['ArrivalOrDeparatureDate'] = arrivalOrDeparatureDate;
    data['ArrivalOrDeparatureTime'] = arrivalOrDeparatureTime;
    data['ReportingDate'] = reportingDate;
    data['ReportingTime'] = reportingTime;
    return data;
  }
}
