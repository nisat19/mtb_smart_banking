import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info_resp.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/account_info/model/fatca_info.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';

class OtherViewModel {
  final Ref ref;
  OtherViewModel(this.ref);

  Future<OtherInfoResp> addOtherInfo(OtherInfoData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).uploadOtherInfo(CustomerOtherInfoReq(
        globalRequest: commonGlobalRequest.globalRequest, data: data));
  }

  Future<UploadDocumentRes> addFatcaInfo(FATCAData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).uploadFatcaInfo(CustomerFATCAReq(
        globalRequest: commonGlobalRequest.globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => OtherViewModel(ref));

final otherInfoProvider = FutureProvider.autoDispose
    .family<OtherInfoResp, OtherInfoData>((ref, arg) async {
  return ref.watch(viewModelProvider).addOtherInfo(arg);
});

final fatcaInfoProvider = FutureProvider.autoDispose
    .family<UploadDocumentRes, FATCAData>((ref, arg) async {
  return ref.watch(viewModelProvider).addFatcaInfo(arg);
});

final purposeListProvider =
    FutureProvider.autoDispose<List<PurposeData>>((ref) async {
      CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

  return ref
      .watch(apiServiceProvider)
      .getPurposeList(CommonGlobalRequest(globalRequest: commonGlobalRequest.globalRequest));
});

final branchListProvider =
    FutureProvider.autoDispose<List<BranchData>>((ref) async {
  CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

  return ref
      .watch(apiServiceProvider)
      .getBranchList(CommonGlobalRequest(globalRequest: commonGlobalRequest.globalRequest));
});
