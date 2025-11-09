import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class ProductRequest {
  GlobalRequest? globalRequest;
  ProductRequestData? data;

  ProductRequest({this.globalRequest, this.data});

  ProductRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? ProductRequestData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class ProductRequestData {
  String? companyID;

  ProductRequestData({this.companyID});

  ProductRequestData.fromJson(Map<String, dynamic> json) {
    companyID = json['CompanyID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CompanyID'] = companyID;
    return data;
  }
}


// Response
class ProductResponse {
  late GlobalResponse globalResponse;
  List<ProductData>? data;

  ProductResponse({required this.globalResponse, this.data});

  ProductResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = GlobalResponse.fromJson(json['GlobalResponse']);
    if (json['Data'] != null) {
      data = <ProductData>[];
      json['Data'].forEach((v) {
        data!.add(ProductData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['GlobalResponse'] = globalResponse!.toJson();
      if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ProductData {
  String? typeId;
  String? typeName;
  List<Product>? products;

  ProductData({this.typeId, this.typeName, this.products});

  ProductData.fromJson(Map<String, dynamic> json) {
    typeId = json['TypeId'];
    typeName = json['TypeName'];
    if (json['Products'] != null) {
      products = <Product>[];
      json['Products'].forEach((v) {
        products!.add(Product.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TypeId'] = typeId;
    data['TypeName'] = typeName;
    if (products != null) {
      data['Products'] = products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  String? id;
  String? code;
  String? type;
  String? title;
  String? subTitle;
  String? description;
  String? configuration;
  String? checkPreDefineData;
  List<SubProduct>? subProducts;

  Product(
      {this.id,
      this.code,
      this.type,
      this.title,
      this.subTitle,
      this.description,
      this.configuration,
      this.checkPreDefineData,
      this.subProducts});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    code = json['Code'];
    type = json['Type'];
    title = json['Title'];
    subTitle = json['SubTitle'];
    description = json['Description'];
    configuration = json['Configuration'];
    checkPreDefineData = json['CheckPreDefineData'];
    if (json['SubProducts'] != null) {
      subProducts = <SubProduct>[];
      json['SubProducts'].forEach((v) {
        subProducts!.add(SubProduct.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Code'] = code;
    data['Type'] = type;
    data['Title'] = title;
    data['SubTitle'] = subTitle;
    data['Description'] = description;
    data['Configuration'] = configuration;
    data['CheckPreDefineData'] = checkPreDefineData;
    if (subProducts != null) {
      data['SubProducts'] = subProducts!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubProduct {
  String? id;
  String? name;
  String? cardType;
  String? issureType;
  String? productCode;
  String? virtualOrPlastic;
  String? samplePan;
  String? configuration;
  String? checkPreDefineData;
  String? productImage;

  SubProduct(
      {this.id,
      this.name,
      this.cardType,
      this.issureType,
      this.productCode,
      this.virtualOrPlastic,
      this.samplePan,
      this.configuration,
      this.checkPreDefineData,
      this.productImage});

  SubProduct.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    cardType = json['CardType'];
    issureType = json['IssureType'];
    productCode = json['ProductCode'];
    virtualOrPlastic = json['VirtualOrPlastic'];
    samplePan = json['SamplePan'];
    configuration = json['Configuration'];
    checkPreDefineData = json['CheckPreDefineData'];
    productImage = json['ProductImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Name'] = name;
    data['CardType'] = cardType;
    data['IssureType'] = issureType;
    data['ProductCode'] = productCode;
    data['VirtualOrPlastic'] = virtualOrPlastic;
    data['SamplePan'] = samplePan;
    data['Configuration'] = configuration;
    data['CheckPreDefineData'] = checkPreDefineData;
    data['ProductImage'] = productImage;
    return data;
  }
}

// Configuration

class ProductConfiguration {
  String? fINANCEINFOISUPDATE;
  String? fINANCETRANSACTIONISREQUIRED;
  String? nOMINEEISREQUIRED;
  String? oFFICEADDRESSISUPDATE;
  String? tINISREQUIRED;
  String? iSCHECKLOANLIMIT;
  String? oFFICEADDRESSAUTOFILEE;
  String? oFFICEADDRESSCOMPANY;
  String? pERMANENTADDRESSISUPDATE;

  ProductConfiguration(
      {this.fINANCEINFOISUPDATE,
      this.fINANCETRANSACTIONISREQUIRED,
      this.nOMINEEISREQUIRED,
      this.oFFICEADDRESSISUPDATE,
      this.tINISREQUIRED,
      this.iSCHECKLOANLIMIT,
      this.oFFICEADDRESSAUTOFILEE,
      this.oFFICEADDRESSCOMPANY,
      this.pERMANENTADDRESSISUPDATE});

  ProductConfiguration.fromJson(Map<String, dynamic> json) {
    fINANCEINFOISUPDATE = json['FINANCE_INFO_IS_UPDATE'];
    fINANCETRANSACTIONISREQUIRED = json['FINANCE_TRANSACTION_IS_REQUIRED'];
    nOMINEEISREQUIRED = json['NOMINEE_IS_REQUIRED'];
    oFFICEADDRESSISUPDATE = json['OFFICE_ADDRESS_IS_UPDATE'];
    tINISREQUIRED = json['TIN_IS_REQUIRED'];
    iSCHECKLOANLIMIT = json['IS_CHECK_LOAN_LIMIT'];
    oFFICEADDRESSAUTOFILEE = json['OFFICE_ADDRESS_AUTO_FILEE'];
    oFFICEADDRESSCOMPANY = json['OFFICE_ADDRESS_COMPANY'];
    pERMANENTADDRESSISUPDATE = json['PERMANENT_ADDRESS_IS_UPDATE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FINANCE_INFO_IS_UPDATE'] = fINANCEINFOISUPDATE;
    data['FINANCE_TRANSACTION_IS_REQUIRED'] = fINANCETRANSACTIONISREQUIRED;
    data['NOMINEE_IS_REQUIRED'] = nOMINEEISREQUIRED;
    data['OFFICE_ADDRESS_IS_UPDATE'] = oFFICEADDRESSISUPDATE;
    data['TIN_IS_REQUIRED'] = tINISREQUIRED;
    data['IS_CHECK_LOAN_LIMIT'] = iSCHECKLOANLIMIT;
    data['OFFICE_ADDRESS_AUTO_FILEE'] = oFFICEADDRESSAUTOFILEE;
    data['OFFICE_ADDRESS_COMPANY'] = oFFICEADDRESSCOMPANY;
    data['PERMANENT_ADDRESS_IS_UPDATE'] = pERMANENTADDRESSISUPDATE;
    return data;
  }
}


