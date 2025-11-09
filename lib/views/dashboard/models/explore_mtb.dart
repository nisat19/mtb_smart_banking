// ATM

import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:global_configuration/global_configuration.dart';

class ATMInfoResp {
  String? loadATMAllInfoAndroidResult;

  ATMInfoResp({this.loadATMAllInfoAndroidResult});

  ATMInfoResp.fromJson(Map<String, dynamic> json) {
    loadATMAllInfoAndroidResult = json['LoadATMAllInfo_androidResult'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['LoadATMAllInfo_androidResult'] = loadATMAllInfoAndroidResult;
    return data;
  }
}

class ATMInfo {
  final String atmName;
  final String atmAddress;
  final String atmLat;
  final String atmLon;

  ATMInfo({
    required this.atmName,
    required this.atmAddress,
    required this.atmLat,
    required this.atmLon,
  });

  // Factory constructor to create an ATM object from a map
  factory ATMInfo.fromJson(Map<String, dynamic> json) {
    return ATMInfo(
      atmName: json['atm_name'],
      atmAddress: json['atm_address'],
      atmLat: json['atm_lat'],
      atmLon: json['atm_lon'],
    );
  }
}

// Branch

class BranchInfoResp {
  String? loadBranchAllInfoAndroidResult;

  BranchInfoResp({this.loadBranchAllInfoAndroidResult});

  BranchInfoResp.fromJson(Map<String, dynamic> json) {
    loadBranchAllInfoAndroidResult = json['LoadBranchAllInfo_androidResult'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['LoadBranchAllInfo_androidResult'] =
        this.loadBranchAllInfoAndroidResult;
    return data;
  }
}

class BranchInfo {
  final String branchCode;
  final String branchName;
  final String branchAddress;
  final String branchCountry;
  final String branchLat;
  final String branchLon;

  BranchInfo({
    required this.branchCode,
    required this.branchName,
    required this.branchAddress,
    required this.branchCountry,
    required this.branchLat,
    required this.branchLon,
  });

  // Factory constructor to create an branch object from a map
  factory BranchInfo.fromJson(Map<String, dynamic> json) {
    return BranchInfo(
      branchCode: json['branch_code'],
      branchName: json['branch_name'],
      branchAddress: json['branch_address'],
      branchCountry: json['branch_country'],
      branchLat: json['branch_lat'],
      branchLon: json['branch_lon'],
    );
  }
}

//

class PrivilegeModel {
  String title;
  IconData icon;
  String url;

  PrivilegeModel({
    required this.title,
    required this.icon,
    required this.url,
  });
}

final List<PrivilegeModel> privilegeDataSet =
[
  PrivilegeModel(title: "Benefits and Services", icon: FontAwesomeIcons.award, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/benifits.html"),
  PrivilegeModel(title: "Becoming a Member", icon: FontAwesomeIcons.crown, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/member.html"),
  PrivilegeModel(title: "Privilege Partners", icon: FontAwesomeIcons.handshake, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/partners.html"),
  PrivilegeModel(title: "Privilege FAQ", icon: FontAwesomeIcons.circleQuestion, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/faq.html"),
  PrivilegeModel(title: "Schedule of Charges", icon: FontAwesomeIcons.clipboardList, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/charges.html"),
  PrivilegeModel(title: "Contact Us", icon: FontAwesomeIcons.phoneVolume, url: "${GlobalConfiguration().getValue("base_url")}/${GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP"}/Privilege/contactus.html")
];
