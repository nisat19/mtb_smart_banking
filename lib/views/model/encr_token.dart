class EncrToken {
  String? encrToken;

  EncrToken({this.encrToken});

  EncrToken.fromJson(Map<String, dynamic> json) {
    encrToken = json['encrToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['encrToken'] = encrToken;
    return data;
  }
}
