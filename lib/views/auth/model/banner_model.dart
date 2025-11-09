import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BannerModelResp {
  GlobalResponse? globalResponse;
  BannerModelRespData? data;

  BannerModelResp({this.globalResponse, this.data});

  BannerModelResp.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? BannerModelRespData.fromJson(json['Data'])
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

class BannerModelRespData {
  List<BannerModelRespBanner>? banner;
  Props? props;
  Promo? promo;
  Splash? splash;

  BannerModelRespData({this.banner, this.props, this.promo});

  BannerModelRespData.fromJson(Map<String, dynamic> json) {
    if (json['Banner'] != null) {
      banner = <BannerModelRespBanner>[];
      json['Banner'].forEach((v) {
        banner!.add(BannerModelRespBanner.fromJson(v));
      });
    }
    props = json['Props'] != null ? Props.fromJson(json['Props']) : null;
    promo = json['Promo'] != null ? Promo.fromJson(json['Promo']) : null;
    splash = json['Splash'] != null ? Splash.fromJson(json['Splash']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (banner != null) {
      data['Banner'] = banner!.map((v) => v.toJson()).toList();
    }
    if (props != null) {
      data['Props'] = props!.toJson();
    }
    if (promo != null) {
      data['Promo'] = promo!.toJson();
    }
    if (splash != null) {
      data['Splash'] = splash!.toJson();
    }
    return data;
  }
}

class BannerModelRespBanner {
  String? background;
  String? border;
  String? borderSize;
  String? radius;
  String? foreground;
  BannerModelRespPadding? padding;
  List<BannerModelRespColumns>? columns;

  BannerModelRespBanner(
      {this.background,
      this.border,
      this.borderSize,
      this.radius,
      this.foreground,
      this.padding,
      this.columns});

  BannerModelRespBanner.fromJson(Map<String, dynamic> json) {
    background = json['Background'];
    border = json['Border'];
    borderSize = json['BorderSize'];
    radius = json['Radius'];
    foreground = json['Forground'];
    padding = json['Padding'] != null
        ? BannerModelRespPadding.fromJson(json['Padding'])
        : null;
    if (json['Columns'] != null) {
      columns = <BannerModelRespColumns>[];
      json['Columns'].forEach((v) {
        columns!.add(BannerModelRespColumns.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Background'] = background;
    data['Border'] = border;
    data['BorderSize'] = borderSize;
    data['Radius'] = radius;
    data['Forground'] = foreground;
    if (padding != null) {
      data['Padding'] = padding!.toJson();
    }
    if (columns != null) {
      data['Columns'] = columns!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BannerModelRespPadding {
  String? top;
  String? bottom;
  String? left;
  String? right;

  BannerModelRespPadding({this.top, this.bottom, this.left, this.right});

  BannerModelRespPadding.fromJson(Map<String, dynamic> json) {
    top = json['Top'];
    bottom = json['Bottom'];
    left = json['Left'];
    right = json['Right'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Top'] = top;
    data['Bottom'] = bottom;
    data['Left'] = left;
    data['Right'] = right;
    return data;
  }
}

class BannerModelRespColumns {
  int? colspan;
  String? background;
  String? border;
  String? borderSize;
  String? radius;
  String? foreground;
  BannerModelRespPadding? padding;
  List<BannerModelRespChilds>? childs;

  BannerModelRespColumns(
      {this.colspan,
      this.background,
      this.border,
      this.borderSize,
      this.radius,
      this.foreground,
      this.padding,
      this.childs});

  BannerModelRespColumns.fromJson(Map<String, dynamic> json) {
    colspan = json['Colspan'];
    background = json['Background'];
    border = json['Border'];
    borderSize = json['BorderSize'];
    radius = json['Radius'];
    foreground = json['Forground'];
    padding = json['Padding'] != null
        ? BannerModelRespPadding.fromJson(json['Padding'])
        : null;
    if (json['Childs'] != null) {
      childs = <BannerModelRespChilds>[];
      json['Childs'].forEach((v) {
        childs!.add(BannerModelRespChilds.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Colspan'] = colspan;
    data['Background'] = background;
    data['Border'] = border;
    data['BorderSize'] = borderSize;
    data['Radius'] = radius;
    data['Forground'] = foreground;
    if (padding != null) {
      data['Padding'] = padding!.toJson();
    }
    if (childs != null) {
      data['Childs'] = childs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BannerModelRespChilds {
  String? type;
  String? background;
  String? border;
  String? borderSize;
  String? radius;
  String? foreground;
  String? size;
  String? position;
  String? style;
  String? content;
  String? link;
  BannerModelRespPadding? padding;

  BannerModelRespChilds(
      {this.type,
      this.background,
      this.border,
      this.borderSize,
      this.radius,
      this.foreground,
      this.size,
      this.position,
      this.style,
      this.content,
      this.link,
      this.padding});

  BannerModelRespChilds.fromJson(Map<String, dynamic> json) {
    type = json['Type'];
    background = json['Background'];
    border = json['Border'];
    borderSize = json['BorderSize'];
    radius = json['Radius'];
    foreground = json['Forground'];
    size = json['Size'];
    position = json['Position'];
    style = json['Style'];
    content = json['Content'];
    link = json['Link'];
    padding = json['Padding'] != null
        ? BannerModelRespPadding.fromJson(json['Padding'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Type'] = type;
    data['Background'] = background;
    data['Border'] = border;
    data['BorderSize'] = borderSize;
    data['Radius'] = radius;
    data['Forground'] = foreground;
    data['Size'] = size;
    data['Position'] = position;
    data['Style'] = style;
    data['Content'] = content;
    data['Link'] = link;
    if (padding != null) {
      data['Padding'] = padding!.toJson();
    }
    return data;
  }
}

class Props {
  bool? speakToAvatar;
  String? speakToMeIcon;
  String? avatarLink;

  Props({this.speakToAvatar, this.speakToMeIcon, this.avatarLink});

  Props.fromJson(Map<String, dynamic> json) {
    speakToAvatar = json['SpeakToAvatar'];
    speakToMeIcon = json['SpeakToMeIcon'];
    avatarLink = json['AvatarLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['SpeakToAvatar'] = speakToAvatar;
    data['SpeakToMeIcon'] = speakToMeIcon;
    data['AvatarLink'] = avatarLink;
    return data;
  }
}

class Promo {
  String? image;
  String? version;

  Promo({this.image, this.version});

  Promo.fromJson(Map<String, dynamic> json) {
    image = json['Image'];
    version = json['Version'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Image'] = image;
    data['Version'] = version;
    return data;
  }
}

class Splash {
  String? link;
  String? version;
  String? height;
  String? width;

  Splash({this.link, this.version, this.height, this.width});

  Splash.fromJson(Map<String, dynamic> json) {
    link = json['Link'];
    version = json['Version'];
    height = json['Height'];
    width = json['Width'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Link'] = link;
    data['Version'] = version;
    data['Height'] = height;
    data['Width'] = width;
    return data;
  }
}
