class GlobalRequest {
  int? channelId;
  String? encryptedToken;
  String? sID;
  String? requestReferenceCode;
  String? clientIPAddress;
  int? version;
  String? appVersion;

  GlobalRequest(
      {this.channelId,
      this.encryptedToken,
      this.sID,
      this.requestReferenceCode,
      this.clientIPAddress,
      this.version,
      this.appVersion});

  factory GlobalRequest.fromJson(Map<String, dynamic> json) => GlobalRequest(
      channelId: int.parse(json['ChannelId']),
      encryptedToken: json['EncryptedToken'],
      sID: json['SID'],
      requestReferenceCode: json['RequestReferenceCode'],
      clientIPAddress: json['ClientIPAddress'],
      version: int.parse(json['Version']),
      appVersion: json['AppVersion']);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ChannelId'] = channelId;
    data['EncryptedToken'] = encryptedToken;
    data['SID'] = sID;
    data['RequestReferenceCode'] = requestReferenceCode;
    data['ClientIPAddress'] = clientIPAddress;
    data['Version'] = version;
    data['AppVersion'] = appVersion;
    return data;
  }
}

class GlobalRequestServiceType {
  GlobalRequest? globalRequest;
  String? serviceType;

  GlobalRequestServiceType({this.globalRequest, this.serviceType});

  GlobalRequestServiceType.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class CommonGlobalRequest {
  late GlobalRequest globalRequest;

  CommonGlobalRequest({required this.globalRequest});

  CommonGlobalRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = GlobalRequest.fromJson(json['GlobalRequest']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalRequest'] = globalRequest.toJson();
    return data;
  }
}