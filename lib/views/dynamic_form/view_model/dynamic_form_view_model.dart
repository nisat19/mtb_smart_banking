import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/dynamic_form/model/dynamic_form_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';

class DynamicFormViewModel {
  final Ref ref;
  DynamicFormViewModel(this.ref);

  Future<DynamicViewResp> fetchDynamicFormView(String type) async {
    var result = await AppHelper.getGlobalRequestModel(ref, '');

    GlobalRequest globalRequest = result;
    return ref.watch(apiServiceProvider).getDynamicFormView(
        GlobalRequestServiceType(
            globalRequest: globalRequest, serviceType: await type.encrypted()));
  }
}

final viewModelProvider = Provider((ref) => DynamicFormViewModel(ref));

final dynamicFormViewProvider = FutureProvider.autoDispose
    .family<DynamicViewResp, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchDynamicFormView(arg);
});
