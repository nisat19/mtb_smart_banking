
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/nid/model/signature_resp.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';

class NomineeViewModel {
  final Ref ref;
  NomineeViewModel(this.ref);

  Future<SignatureResp> addNomineeInfo(NomineeInfoData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).uploadNomineeInfo(NomineeInfoReq(
        globalRequest: commonGlobalRequest.globalRequest, data: data));
  }

  Future<NomineeNIDRes> getNIDInfo(NIDReqData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).getNIDSummary(NomineeNIDReq(
        globalRequest: commonGlobalRequest.globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => NomineeViewModel(ref));

final nomineeInfoProvider = FutureProvider.autoDispose
    .family<SignatureResp, NomineeInfoData>((ref, arg) async {
  return ref.watch(viewModelProvider).addNomineeInfo(arg);
});

final nomineeNIDProvider = FutureProvider.autoDispose
    .family<NomineeNIDRes, NIDReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).getNIDInfo(arg);
});

final relationListProvider =
    FutureProvider.autoDispose<List<RelationData>>((ref) async {
  CommonGlobalRequest commonGlobalRequest =
      await AppHelper.getCommonGlobalRequest(ref);
  return ref.watch(apiServiceProvider).getRelationList(
      CommonGlobalRequest(globalRequest: commonGlobalRequest.globalRequest));
});
