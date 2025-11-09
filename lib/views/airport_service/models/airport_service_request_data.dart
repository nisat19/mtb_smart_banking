import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AirportServiceRequestDataDOM {
  GlobalResponse? globalResponse;
  Data? data;

  AirportServiceRequestDataDOM({this.globalResponse, this.data});

  AirportServiceRequestDataDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? Data.fromJson(json['Data']) : null;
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

class Data {
  List<DataObject>? airlines;
  List<DataObject>? countires;
  List<DataObject>? vehicles;

  Data({this.airlines, this.countires, this.vehicles});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['Airlines'] != null) {
      airlines = <DataObject>[];
      json['Airlines'].forEach((v) {
        airlines!.add(DataObject.fromJson(v));
      });
    }
    if (json['Countires'] != null) {
      countires = <DataObject>[];
      json['Countires'].forEach((v) {
        countires!.add(DataObject.fromJson(v));
      });
    }
    if (json['Vehicles'] != null) {
      vehicles = <DataObject>[];
      json['Vehicles'].forEach((v) {
        vehicles!.add(DataObject.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (airlines != null) {
      data['Airlines'] = airlines!.map((v) => v.toJson()).toList();
    }
    if (countires != null) {
      data['Countires'] = countires!.map((v) => v.toJson()).toList();
    }
    if (vehicles != null) {
      data['Vehicles'] = vehicles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DataObject {
  int? id;
  String? name;
  String? code;

  DataObject({this.id, this.name, this.code});

  DataObject.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    code = json['Code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Id'] = id;
    data['Name'] = name;
    data['Code'] = code;
    return data;
  }
}
