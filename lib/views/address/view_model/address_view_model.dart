import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/address/model/address_request.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';

class EmployeeViewModel {
  final Ref ref;
  EmployeeViewModel(this.ref);

  Future<UploadDocumentRes> addAddressInfo(AddressInfoData data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);
    return ref.watch(apiServiceProvider).uploadAddressInfo(
        CustomerAddressInfoReq(
            globalRequest: commonGlobalRequest.globalRequest, data: data));
  }
}

final viewModelProvider = Provider((ref) => EmployeeViewModel(ref));

final addressInfoProvider = FutureProvider.autoDispose
    .family<UploadDocumentRes, AddressInfoData>((ref, arg) async {
  return ref.watch(viewModelProvider).addAddressInfo(arg);
});

final divisionListProvider =
    FutureProvider.autoDispose<List<ResponseData>>((ref) async {
  CommonGlobalRequest commonGlobalRequest =
      await AppHelper.getCommonGlobalRequest(
          ref);

  return ref.watch(apiServiceProvider).getDivisionList(DivisionRequest(
      globalRequest: commonGlobalRequest.globalRequest,
      data: DivisionRequestData(cbsType: "CBS")));
});

final districtListProvider = FutureProvider.autoDispose
    .family<List<ResponseData>, String>((ref, code) async {
  CommonGlobalRequest commonGlobalRequest =
      await AppHelper.getCommonGlobalRequest(
          ref);

  return ref.watch(apiServiceProvider).getDistrictList(DistrictRequest(
      globalRequest: commonGlobalRequest.globalRequest,
      data: DistrictRequestData(cbsType: "CBS", divCode: code)));
});

final thanaListProvider = FutureProvider.autoDispose
    .family<List<ResponseData>, String>((ref, code) async {
  CommonGlobalRequest commonGlobalRequest =
      await AppHelper.getCommonGlobalRequest(
          ref);

  return ref.watch(apiServiceProvider).getThanaList(ThanaRequest(
      globalRequest: commonGlobalRequest.globalRequest,
      data: ThanaRequestData(cbsType: "CBS", distCode: code)));
});

final postListProvider = FutureProvider.autoDispose
    .family<List<ResponseData>, String>((ref, code) async {
  CommonGlobalRequest commonGlobalRequest =
      await AppHelper.getCommonGlobalRequest(
          ref);

  return ref.watch(apiServiceProvider).getPostList(PostRequest(
      globalRequest: commonGlobalRequest.globalRequest,
      data: PostRequestData(cbsType: "CBS", thanaCode: code)));
});
