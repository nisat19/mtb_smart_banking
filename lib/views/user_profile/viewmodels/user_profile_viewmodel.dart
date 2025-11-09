import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/user_profile/model/check_user_email_model.dart';
import 'package:mtb_smart_banking/views/user_profile/model/ecommerce_account_update.dart';
import 'package:mtb_smart_banking/views/user_profile/model/ecommerce_selected_account.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';
import 'package:tuple/tuple.dart';

class UserProfileViewModel {
  final Ref ref;

  UserProfileViewModel(this.ref);

  /*Get Transferrable Accounts*/
  Future<Tuple2<List<AccountInfoData>, String>> getTransferableAccounts(
      String type) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');

    String encType = await AppHelper.getEncypted(type);
    SourceAccountReq accountReq = SourceAccountReq(
        globalRequest: result, data: SourceAccountData(prodType: encType));

    return ref.watch(apiServiceProvider).getTransferableAccounts(accountReq);
  }

  // ?Get Transferrable Acc
  Future<EcommerceSelectedAccountResponseDOM>
      getEcommerceEnableAccounts() async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    GlobalRequestInnerModel requestInnerModel =
        GlobalRequestInnerModel(globalRequest: result);

    return ref
        .watch(apiServiceProvider)
        .getEcommerceEnableAcc(requestInnerModel);
  }

  // ?Get Transferrable Acc
  Future<CommonGlobalResponse> getEcommerceUpdateccounts(
      String selectedAcc, bool isAllAccountSelected) async {
    final result = await AppHelper.getGlobalRequestModel(ref, '');
    EcommerceAccountUpdateReqData reqData = EcommerceAccountUpdateReqData(
        selectedAccounts: selectedAcc,
        isAllAccountSelected: isAllAccountSelected);
    EcommerceAccountUpdateReqDOM reqDOM =
        EcommerceAccountUpdateReqDOM(globalRequest: result, data: reqData);

    return ref.watch(apiServiceProvider).getEcommerceAccUpdate(reqDOM);
  }

  Future<SwitchProfileModeRes> fetchSwitchProfileModel(
      String cardNumber, String cardPin, bool enable) async {
    GlobalRequest globalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');
    SwitchProfileModeReq otpRequest = SwitchProfileModeReq(
        globalRequest: globalRequest,
        data: SwitchProfileModeReqData(
            cardNumber: cardNumber, cardPin: cardPin, enable: enable));
    return ref.watch(apiServiceProvider).switchProfileMode(otpRequest);
  }

  Future<FetchUserEmail> getUserEmail() async {
    GlobalRequest globalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');
    CommonGlobalRequest otpRequest =
        CommonGlobalRequest(globalRequest: globalRequest);
    return ref.watch(apiServiceProvider).fetchUserEmail(otpRequest);
  }

  Future<EmailVerificationCodeRes> getEmailVerificationCode(
      EmailVerificationCodeReqData data) async {
    GlobalRequest globalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');
    EmailVerificationCodeReq otpRequest =
        EmailVerificationCodeReq(globalRequest: globalRequest, data: data);
    return ref.watch(apiServiceProvider).sendEmailVerificationCode(otpRequest);
  }

  Future<AddUserEmailRes> updateUserEmail(AddUserEmailReqData arg
      ) async {
    GlobalRequest globalRequest =
        await AppHelper.getGlobalRequestModel(ref, '');
    AddUserEmailReq otpRequest = AddUserEmailReq(globalRequest: globalRequest, data: arg);
    return ref.watch(apiServiceProvider).addUserEmail(otpRequest);
  }
}

final viewModelProvider = Provider((ref) => UserProfileViewModel(ref));

final sourceAccountsProvider = FutureProvider.autoDispose
    .family<Tuple2<List<AccountInfoData>, String>, AccountType>(
        (ref, arg) async {
  return ref.watch(viewModelProvider).getTransferableAccounts('SOURCE');
});

final ecommerceEnableAccountsProvider =
    FutureProvider.autoDispose<EcommerceSelectedAccountResponseDOM>(
        (ref) async {
  return ref.watch(viewModelProvider).getEcommerceEnableAccounts();
});

final ecommerceAccUpdateProvider = FutureProvider.autoDispose
    .family<CommonGlobalResponse, Tuple2<String, bool>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getEcommerceUpdateccounts(arg.item1, arg.item2);
});

final switchProgileProvider = FutureProvider.autoDispose
    .family<SwitchProfileModeRes, Tuple3<String, String, bool>>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .fetchSwitchProfileModel(arg.item1, arg.item2, arg.item3);
});

final getUserEmailProvider =
    FutureProvider.autoDispose<FetchUserEmail>((ref) async {
  return ref.watch(viewModelProvider).getUserEmail();
});

final emailVerificationCodeProvider = FutureProvider.autoDispose
    .family<EmailVerificationCodeRes, EmailVerificationCodeReqData>((ref, arg) async {
  return ref
      .watch(viewModelProvider)
      .getEmailVerificationCode(arg);
});

final updateUserEmailProvider = FutureProvider.autoDispose
    .family<AddUserEmailRes, AddUserEmailReqData>((ref, arg) async {
  return ref.watch(viewModelProvider).updateUserEmail(arg);
});
