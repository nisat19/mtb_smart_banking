import '../../model/personal_info/personal_data.dart';

class OfferCategoryListResponse {
  GlobalResponse? globalResponse;
  OfferCategoryListResponseData? data;

  OfferCategoryListResponse({this.globalResponse, this.data});

  OfferCategoryListResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? OfferCategoryListResponseData.fromJson(json['Data'])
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

class OfferCategoryListResponseData {
  List<PromoImages>? promoImages;
  List<OfferCatList>? offerCatList;

  OfferCategoryListResponseData({this.promoImages, this.offerCatList});

  OfferCategoryListResponseData.fromJson(Map<String, dynamic> json) {
    if (json['PromoImages'] != null) {
      promoImages = <PromoImages>[];
      json['PromoImages'].forEach((v) {
        promoImages!.add(PromoImages.fromJson(v));
      });
    }
    if (json['OfferCatList'] != null) {
      offerCatList = <OfferCatList>[];
      json['OfferCatList'].forEach((v) {
        offerCatList!.add(OfferCatList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (promoImages != null) {
      data['PromoImages'] = promoImages!.map((v) => v.toJson()).toList();
    }
    if (offerCatList != null) {
      data['OfferCatList'] = offerCatList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PromoImages {
  int? imageId;
  String? imagePath;
  String? link;
  String? promoDetails;

  PromoImages({this.imageId, this.imagePath, this.link, this.promoDetails});

  PromoImages.fromJson(Map<String, dynamic> json) {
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

class OfferCatList {
  String? offerCategory;
  List<CategoryList>? categoryList;

  OfferCatList({this.offerCategory, this.categoryList});

  OfferCatList.fromJson(Map<String, dynamic> json) {
    offerCategory = json['OfferCategory'];
    if (json['CategoryList'] != null) {
      categoryList = <CategoryList>[];
      json['CategoryList'].forEach((v) {
        categoryList!.add(CategoryList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OfferCategory'] = offerCategory;
    if (categoryList != null) {
      data['CategoryList'] = categoryList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CategoryList {
  int? categoryId;
  String? name;
  String? logo;

  CategoryList({this.categoryId, this.name, this.logo});

  CategoryList.fromJson(Map<String, dynamic> json) {
    categoryId = json['CategoryId'];
    name = json['Name'];
    logo = json['Logo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CategoryId'] = categoryId;
    data['Name'] = name;
    data['Logo'] = logo;
    return data;
  }
}
