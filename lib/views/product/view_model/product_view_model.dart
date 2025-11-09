import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';

class ProductViewModel {
  final Ref ref;
  ProductViewModel(this.ref);

  Future<ProductResponse> fetchAllProducts(String companyID) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref, isEncrypted: true);
    ProductRequest productRequest = ProductRequest(
        globalRequest: commonGlobalRequest.globalRequest,
        data: ProductRequestData(companyID: companyID));
    return ref.watch(apiServiceProvider).getOBAllProducts(productRequest);
  }
}

final viewModelProvider = Provider((ref) => ProductViewModel(ref));

final allProductProvider = FutureProvider.autoDispose
    .family<ProductResponse, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchAllProducts(arg);
});
