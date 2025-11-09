import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';

class NIDViewModel {
  final Ref ref;
  NIDViewModel(this.ref);

  Future<UploadDocumentRes> getUploadDocument(UploadDocumentData data) async {
      CommonGlobalRequest commonGlobalRequest = await AppHelper.getCommonGlobalRequest(ref);
      return ref.watch(apiServiceProvider).reqUploadDocument(
          UploadDocumentReq(globalRequest: commonGlobalRequest.globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => NIDViewModel(ref));

final uploadDocumentProvider = FutureProvider.autoDispose
    .family<UploadDocumentRes, UploadDocumentData>((ref, arg) async {
  return ref.watch(viewModelProvider).getUploadDocument(arg);
});
