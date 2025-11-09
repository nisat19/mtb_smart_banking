import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CardOfferMerchantListResponseDom {
  GlobalResponse? globalResponse;
  CardOfferMerchantListResponseData? data;

  CardOfferMerchantListResponseDom({this.globalResponse, this.data});

  CardOfferMerchantListResponseDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? CardOfferMerchantListResponseData.fromJson(json['Data']) : null;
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

class CardOfferMerchantListResponseData {
  List<PromoImage>? promoImage;
  List<Categories>? categories;

  CardOfferMerchantListResponseData({this.promoImage, this.categories});

  CardOfferMerchantListResponseData.fromJson(Map<String, dynamic> json) {
    if (json['PromoImage'] != null) {
      promoImage = <PromoImage>[];
      json['PromoImage'].forEach((v) {
        promoImage!.add(PromoImage.fromJson(v));
      });
    }
    if (json['Categories'] != null) {
      categories = <Categories>[];
      json['Categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (promoImage != null) {
      data['PromoImage'] = promoImage!.map((v) => v.toJson()).toList();
    }
    if (categories != null) {
      data['Categories'] = categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PromoImage {
  int? imageId;
  String? imagePath;
  String? link;

  PromoImage({this.imageId, this.imagePath, this.link});

  PromoImage.fromJson(Map<String, dynamic> json) {
    imageId = json['ImageId'];
    imagePath = json['ImagePath'];
    link = json['Link'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ImageId'] = imageId;
    data['ImagePath'] = imagePath;
    data['Link'] = link;
    return data;
  }
}

class Categories {
  String? categoryName;
  List<MerchantList>? merchantList;

  Categories({this.categoryName, this.merchantList});

  Categories.fromJson(Map<String, dynamic> json) {
    categoryName = json['CategoryName'];
    if (json['MerchantList'] != null) {
      merchantList = <MerchantList>[];
      json['MerchantList'].forEach((v) {
        merchantList!.add(MerchantList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CategoryName'] = categoryName;
    if (merchantList != null) {
      data['MerchantList'] = merchantList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MerchantList {
  int? merchantId;
  String? name;
  String? logo;

  MerchantList({this.merchantId, this.name, this.logo});

  MerchantList.fromJson(Map<String, dynamic> json) {
    merchantId = json['MerchantId'];
    name = json['Name'];
    logo = json['Logo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['MerchantId'] = merchantId;
    data['Name'] = name;
    data['Logo'] = logo;
    return data;
  }
}