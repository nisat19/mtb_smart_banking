import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/dashboard/models/card_offfer.dart';
import 'package:mtb_smart_banking/views/dashboard/models/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/models/profile_image.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:tuple/tuple.dart';

class DashboardViewModel {
  final Ref ref;
  DashboardViewModel(this.ref);

  Future<CardOfferResp> fetchSliderImages(String type) async {
    CommonGlobalRequest commonGlobalRequest =
        await AppHelper.getCommonGlobalRequest(ref);

    CardOfferReq cardOfferReq = CardOfferReq(
        data: CardOfferReqData(screenType: type),
        globalRequest: commonGlobalRequest.globalRequest);
    return ref.watch(apiServiceProvider).getSliderImages(cardOfferReq);
  }

  Future<ATMInfoResp?> fetchAllATM(String type) async {
    // CommonGlobalRequest commonGlobalRequest =
    //     await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).loadAllATM(type);
  }

  Future<BranchInfoResp?> fetchAllBranch(String type) async {
    // CommonGlobalRequest commonGlobalRequest =
    //     await AppHelper.getCommonGlobalRequest(ref);

    return ref.watch(apiServiceProvider).loadAllBranch(type);
  }
  
  Future<CommonGlobalResponse> updProfileImage(String image, String theme) async {
    GlobalRequest globalRequest = await AppHelper.getGlobalRequestModel(ref, "");

    ProfileImageUpdReq cardOfferReq = ProfileImageUpdReq(
        data: ProfileImageUpdReqData(profileImage: image, theme: theme),
        globalRequest: globalRequest);
    return ref.watch(apiServiceProvider).uploadProfileImage(cardOfferReq);
  }
}

final viewModelProvider = Provider((ref) => DashboardViewModel(ref));

final sliderImagesProvider =
    FutureProvider.autoDispose.family<CardOfferResp, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchSliderImages(arg);
});

final atmInfoProvider =
    FutureProvider.autoDispose.family<ATMInfoResp?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchAllATM(arg);
});

final branchInfoProvider =
    FutureProvider.autoDispose.family<BranchInfoResp?, String>((ref, arg) async {
  return ref.watch(viewModelProvider).fetchAllBranch(arg);
});

final updProfileImageProvider =
    FutureProvider.autoDispose.family<CommonGlobalResponse, Tuple2<String, String>>((ref, arg) async {
  return ref.watch(viewModelProvider).updProfileImage(arg.item1, arg.item2);
});
