import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/banner_model.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info_resp.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/loan_info/model/loan_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/nid/model/signature_resp.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/pension_scheme_model.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';

final productTypeState =
    StateProvider<ProductType>((ref) => ProductType.ACCOUNT);

final productListDataState = StateProvider<List<ProductData>>((ref) => []);

final productState = StateProvider<Product>((ref) => Product());

final subProductState = StateProvider<SubProduct>((ref) => SubProduct());

final productConfigState =
    StateProvider<ProductConfiguration>((ref) => ProductConfiguration());

final subProductIdState = StateProvider<int>((ref) => 0);

final companyIdState = StateProvider<int>((ref) => 0);

final agentInfoDataState =
    StateProvider<AgentLoginResData>((ref) => AgentLoginResData());

final nidValueState = StateProvider<String>((ref) => "");

final dobValueState = StateProvider<String>((ref) => "");

final maxAllocatedScore = StateProvider<String>((ref) => "0");

final loanOpeningAmountState = StateProvider<String>((ref) => "0");

final nomineeInfoDataState =
    StateProvider<NomineeInfoData>((ref) => NomineeInfoData());

final nomineeAddressDataState =
    StateProvider<NIDResData>((ref) => NIDResData());

final nomineeNIDDataState = StateProvider<NIDResData>((ref) => NIDResData());

final personalInfoDataState =
    StateProvider<PersonDetailsModel>((ref) => PersonDetailsModel());

final personalDataReqState =
    StateProvider<PersonalDataReq>((ref) => PersonalDataReq());

final addressInfoDataState =
    StateProvider<AddressInfoData>((ref) => AddressInfoData());

final othersInfoRespState =
    StateProvider<OtherInfoResp>((ref) => OtherInfoResp());

final signatureReqState =
    StateProvider<SignatureResp>((ref) => SignatureResp());

// Tuition Fees
final feesGetBillDataState = StateProvider<GetBillData>((ref) => GetBillData());

final otpDataStateProvider = StateProvider<SendOTPData>((ref) => SendOTPData());

final sessionStateProvider = StateProvider<String>((ref) => "");

final encryptedTokenStateProvider = StateProvider<String>((ref) => "");

final finalMsgStateProvider =
    StateProvider<RespUploadInfo>((ref) => RespUploadInfo());

final mfsDataState = StateProvider<TransferTypeResponseData>(
    (ref) => TransferTypeResponseData());

final bankingTypeDataState =
    StateProvider<LoadAccountProductBankingResponseData>(
        (ref) => LoadAccountProductBankingResponseData());

final fdrProductTypeDataState =
    StateProvider<ProductInfoModel>((ref) => ProductInfoModel());

final fdrlinkedAccDataState =
    StateProvider<AccountInfoModel>((ref) => AccountInfoModel());

final txnAccountInfoState =
    StateProvider<FundTxnAccountInfo>((ref) => FundTxnAccountInfo());

final bannerModelStateProvider =
    StateProvider<List<BannerModelRespBanner>?>((ref) => null);

final userProfileResultState =
    StateNotifierProvider<UserProfileResultNotifier, AppLoginResData>((ref) {
  return UserProfileResultNotifier();
});

final hideNidEditButton = StateProvider<bool>((ref) => false);
final hideNomineeNidEditButton = StateProvider<bool>((ref) => false);
final selectedThemeIndex = StateProvider<int>((ref) => 0);

final selfRegVerifyDataState = StateProvider<SelfRegVerifyAccountRespData>(
    (ref) => SelfRegVerifyAccountRespData());

// Pension Schema
final pensionSchemaBillData =
    StateProvider<BillResData>((ref) => BillResData());

const String REMEMBER_USERNAME = "REMEMBER_USERNAME";
const String ENCRYPTED_TOKEN = "ENCRYPTED_TOKEN";
const String USER_READ_ONLY = "USER_READ_ONLY";
const String USER_HAS_EMAIL = "USER_HAS_EMAIL";
const String DARK_THEME_DEFAULT = "DARK_THEME_DEFAULT";
const String SHOW_PROMO = "SHOW_PROMO";
const String SPLASH_PROMO = "SHOW_PROMO";
const String SixDigitLoginPIN = "SixDigitLoginPIN";
const String SixDigitLoginPINEnabled = "SixDigitLoginPINEnabled";

final deviceIDStateProvider = StateProvider<String>((ref) => "");

final profilePhotoStateProvider = StateProvider<String>((ref) => "");

class UserProfileResultNotifier extends StateNotifier<AppLoginResData> {
  UserProfileResultNotifier() : super(AppLoginResData());

  void update(AppLoginResData data) {
    state = data;
  }
}
