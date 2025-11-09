import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';

class EmployeeViewModel {
  final Ref ref;
  EmployeeViewModel(this.ref);

  Future<UploadDocumentRes> uploadPersonalInfo(PersonalDataReq data) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).uploadPersonalInfo(UploadPersonalInfo(
        globalRequest: commonGlobalRequest.globalRequest, data: data));
  }

  Future<List<ProfessionData>> getProfessions() async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    ProfessionResponse data = await ref
        .watch(apiServiceProvider)
        .getProfessionList(commonGlobalRequest);
    if (data.globalResponse!.isValid!) {
      return data.data!;
    } else {
      return [];
    }
  }
}

final viewModelProvider = Provider((ref) => EmployeeViewModel(ref));

final uploadPersonalInfoProvider = FutureProvider.autoDispose
    .family<UploadDocumentRes, PersonalDataReq>((ref, arg) async {
  return ref.watch(viewModelProvider).uploadPersonalInfo(arg);
});

final fetchProfessionsProvider =
    FutureProvider.autoDispose<List<ProfessionData>>((ref) async {
  return ref.watch(viewModelProvider).getProfessions();
});
