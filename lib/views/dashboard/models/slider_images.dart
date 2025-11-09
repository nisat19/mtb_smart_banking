class SliderImageResp {
  String? iD;
  String? name;
  String? image;

  SliderImageResp({this.iD, this.name, this.image});

  SliderImageResp.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    name = json['Name'];
    image = json['Image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ID'] = this.iD;
    data['Name'] = this.name;
    data['Image'] = this.image;
    return data;
  }
}
