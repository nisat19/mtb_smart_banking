/*
 * Update By Arifur Rahaman
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/accounts/models/add_account_models.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_response.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_stop_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_final.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_list_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/auth/model/banner_model.dart';
import 'package:mtb_smart_banking/views/auth/model/biometric_login_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/change_password.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_details_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_enable_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_register_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_accept_reject_rtp_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_direct_pay_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_add_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/rtp_request_dom.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/card_bill_payment_request_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_beneficiary_response_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_details_req_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/credit_card_details_res_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/usd_currency_rate_req_dom.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/models/usd_currency_rate_res_dom.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_dom.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_update_dom.dart';
import 'package:mtb_smart_banking/views/card_pin_service/models/card_pin_reset_change_req.dart';
import 'package:mtb_smart_banking/views/certificates/model/currency_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_list_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_details_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/stop_cheque_request_dom.dart';
import 'package:mtb_smart_banking/views/currency/model/currency_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/card_offfer.dart';
import 'package:mtb_smart_banking/views/dashboard/models/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/models/profile_image.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/biometric_status_change_request.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/profile_setting.dart';
import 'package:mtb_smart_banking/views/dynamic_form/model/dynamic_form_model.dart';
import 'package:mtb_smart_banking/views/history/models/history_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_res_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_change_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_Verification_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_final_request.dart';
import 'package:mtb_smart_banking/views/password/models/password_sms_email_verify_dom.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info_resp.dart';
import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/card_offer_erchant_list_response_dom.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/card_offer_merchant_list_request_dom.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/offer_category_list_response.dart';
import 'package:mtb_smart_banking/views/cards/models/card_endorsment.dart';
import 'package:mtb_smart_banking/views/cards/models/card_reward.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/models/card_tap_balance.dart';
import 'package:mtb_smart_banking/views/account_info/model/fatca_info.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info.dart';
import 'package:mtb_smart_banking/views/address/model/address_info.dart';
import 'package:mtb_smart_banking/views/address/model/address_request.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_request.dart';
import 'package:mtb_smart_banking/views/auth/model/otp_response.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/employment/model/employee_model.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/customer_nominee_info_request.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/loan/dom/eligible_fdr_dps_account_response_dom.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_product_info.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_response_dom.dart';
import 'package:mtb_smart_banking/views/loan_info/model/loan_model.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/model/response/stepper_one.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/model/source_card_model.dart';
import 'package:mtb_smart_banking/views/nid/model/signature_resp.dart';
import 'package:mtb_smart_banking/views/nid/model/upload_document.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_info.dart';
import 'package:mtb_smart_banking/views/nominee/model/nominee_nid_req.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/history_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/pension_scheme_model.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_merchant_otp_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_status_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_parse_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payment_final_dom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/school_fees/model/card_balance_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_add_req_response.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_info_response.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_limit_details_req.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_limit_details_res.dart';
import 'package:mtb_smart_banking/views/transaction_limits/models/transaction_list_response_dom.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/last_sixmonth_transaction_response.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_request.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_response.dart';
import 'package:mtb_smart_banking/views/transfer/dom/account_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/bank_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_request_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/card_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_request_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/district_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/get_card_service_charge_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/other_bank_account_transfer.dart';
import 'package:mtb_smart_banking/views/transfer/dom/own_tranfer_DOM.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/user_profile/model/check_user_email_model.dart';
import 'package:mtb_smart_banking/views/user_profile/model/ecommerce_account_update.dart';
import 'package:mtb_smart_banking/views/user_profile/model/ecommerce_selected_account.dart';
import 'package:mtb_smart_banking/views/user_profile/model/switch_profile_mode.dart';
import 'package:mtb_smart_banking/views/users/model/user_id_recovery_final.dart';
import 'package:mtb_smart_banking/views/users/model/user_id_recovery_mobile_request.dart';
import 'package:mtb_smart_banking/views/users/model/user_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:tuple/tuple.dart';

abstract class APIServices {
  Future<List<UserModel>> getUsers();

  Future<List<ResponseData>> getDivisionList(DivisionRequest request);

  Future<List<ResponseData>> getDistrictList(DistrictRequest request);

  Future<List<ResponseData>> getThanaList(ThanaRequest request);

  Future<List<ResponseData>> getPostList(PostRequest request);

  Future<OTPResponse> getCustomerOTP(OTPRequest request);

  Future<StepperOneResponse> verifyCustomerOTP(VerifyCustomerOTPReq request);

  Future<UploadDocumentRes> uploadFatcaInfo(CustomerFATCAReq request);

  Future<SignatureResp> uploadNomineeInfo(NomineeInfoReq request);

  Future<UploadDocumentRes> reqUploadDocument(UploadDocumentReq request);

  Future<UploadDocumentRes> uploadPersonalInfo(UploadPersonalInfo request);

  Future<UploadDocumentRes> uploadAddressInfo(CustomerAddressInfoReq request);

  Future<OtherInfoResp> uploadOtherInfo(CustomerOtherInfoReq request);

  Future<List<AccountData>> getAccountSummary(GlobalRequestServiceType request);

  Future<Tuple2<List<AccountInfoData>, String>> getTransferableAccounts(
      SourceAccountReq request);

  Future<CardBalanceResponse?> getCardBalance(CardBalanceRequest request);
  Future<Tuple2<List<SourceCardData>, String>> getTransferableCards(
      SourceCardReq request);

  Future<NomineeNIDRes> getNIDSummary(NomineeNIDReq request);

  Future<InstituteModel?> getInstitues(InstituteReq request);

  Future<InstituteDetailRes> getInstituteDetail(InstituteDetailReq request);

  Future<FeesGetBillRes?> getFeesGetBill(
      FeesGetBillReq request, bool isDynamic);

  Future<FeesPaymentRes?> getFeesGetPayment(FeesPaymentReq request);

  Future<SendOTPRes> getFeesOTP(SendOTPReq request);

  Future<ReceiptDownloadRes?> getFeesDownloadInvoice(
      ReceiptDownloadReq request);

  Future<GetCardServiceChargeResponseDOM> getCardServiceCharge(
      GetCardServiceChargeRequestDOM request);

  Future<OwnTransferResponseDOM> getOwnTransferResponse(
      OwnTransferRequestDOM request);

  Future<List<BranchData>> getBranchList(CommonGlobalRequest request);

  Future<List<PurposeData>> getPurposeList(CommonGlobalRequest request);

  Future<List<RelationData>> getRelationList(CommonGlobalRequest request);

  Future<MTBOtherAccountBeneficiaryResponseDOM> getMtbAccountBeneficiary(
      MTBOtherAccountBeneficiaryRequestDOM request);

  Future<CardSummaryResponse?> getCardSummary(GlobalRequestServiceType request);

  Future<CreditCardDetailResponse?> getCardDetail(CardDetailRequest request);

  Future<CardStatementResponse?> getCardStatement(CardStatementRequest request);

  Future<AccountHolderNameResponseDOM?> getAccountHolderName(
      AccountHolderNameRequestDOM requestDOM);

  Future<CardEndorsementResponse?> getCardEndorsment(
      CardEndorsementRequest requestDOM);

  Future<CardTapBalanceResponse?> getCardTapBalance(
      CardTapBalanceRequest requestDOM);
  Future<AccountHolderNameServiceResponseDOM> getAccountHolderNameIBMW(
      AccountHolderNameNewRequestDOM requestDOM);

  Future<CardHolderNameNewResponsetDOM> getCardHolderNameIBMW(
      CardHolderNameNewRequestDOM requestDOM);

  Future<FundTransferResponse> getFundTransferResponse(
      FundTransferRequest request);

  Future<Tuple2<List<MFSData>, String>> getMfsListReqResponse(
      GlobalRequestInnerModel request);

  Future<DepositLinkAccountResponseModel> getDepositLinkAccountDetails(
      DepositLinkAccountRequestModel request);

  Future<DepositAccountProductInfoV2Response> getAccountProductInfoV2Details(
      DepositAccountProductInfoRequestModel request);
  Future<CustomerAndNomineeInfoResponseModel> getCustomerNomineeInfoDetails(
      CustomerAndNomineeInfoRequestModel request);

  Future<ProductResponse> getOBAllProducts(ProductRequest request);

  Future<CardRewardRes> getCardReward(CardRewardReq request);

  Future<LastSixMonthTransactionResponse> getLastSixMonthTransactionData(
      CommonGlobalRequest request);

  Future<MonthlyTransactionDetalisResponseDOM> getMonthlyTransactionDetails(
      MonthlyTransactionDetalisRequestDOM request);
  Future<ProfessionResponse> getProfessionList(CommonGlobalRequest request);

  Future<EligibleFdrDpsAccountResponseDOM> getEligibleFdrDpsAccountList(
      SourceAccountReq request);

  Future<LoanProductInfoResponseDOM> getLoanProductInfo(
      SourceAccountReq request);

  Future<AgentLoginResponse> getAgentLogin(AgentLoginRequest request);

  Future<AgentLoginResponse> getAgentDeviceAdd(AgentDeviceAddRequest request);

  Future<AppLoginRes> getApplicationLogin(
      AppLoginReq request, String encryptedToken);

  Future<AppLoginRes> getApplicationDeviceAdd(AppDeviceAddReq request);

  Future<LoanFdrDpsResponseDOM> getCreateLoanFdrDpsResponse(
      LoanRequestDOM requestDOM);

  Future<OfferCategoryListResponse> getCardOfferCategoryList(
      GlobalRequestInnerModel requestInnerModel);

  Future<CardOfferMerchantListResponseDom> getCardOfferMerchantList(
      CardOfferMerchantListRequestDom requestDom);

  Future<FundTxnHistory> getFundTxnHistory(CommonGlobalRequest request);

  Future<FundTxnAccountInfo> getFundTxnAccountInfo(CommonGlobalRequest request);

  Future<FundTxnDisburseRes> getFundTxnDisburse(FundTxnDisburseReq request);

  Future<AvailableCardResp> getAvailableCards(CommonGlobalRequest request);

  Future<CommonGlobalResponse> addSelfCard(AddSelfCardReq request);

  Future<DistrictResponseDOM> getOtherBankDistrictList(
      DistrictRequestDOM request);

  Future<BankResponseDOM> getOtherBanktList(DistrictRequestDOM request);

  Future<BranchResponseDOM> getOtherBankBranchList(BranchRequestDOM request);

  Future<TransferTypeResponseDOM> getTransferTypeList(
      TransferTypeRequestDOM request);

  Future<OtherBankTransferResponseDOM> getOtherBankTransferResponse(
      OtherBankTransferRequestDOM request);

  Future<GetBillResModel> getBillInformation(GetBillModel request);

  Future<HistoryResponseDOM> getTransferPaymentHistory(
      HistoryRequestDOM request);

  Future<EcommerceSelectedAccountResponseDOM> getEcommerceEnableAcc(
      GlobalRequestInnerModel request);

  Future<CommonGlobalResponse> getEcommerceAccUpdate(
      EcommerceAccountUpdateReqDOM reqDOM);

  Future<CommonGlobalResponse> checkAuthSession(CommonGlobalRequest request);

  Future<AccountDetailsResDOM> getAccountDetails(AccountDetailsReqDOM reqDOM);

  Future<DownloadReceiptResDOM> getReceiptDownload(
      DownloadReceiptReqDOM reqDOM);

  Future<AccountTransactionResDOM> getAccountTransaction(
      AccountTransactionReqDOM reqDOM);

  Future<CommonGlobalResponse> changePassword(ChangePasswordReq request);

  Future<SwitchProfileModeRes> switchProfileMode(SwitchProfileModeReq request);
  Future<PasswordResetVerificationResDOM> forgetPasswordVerify(
      PasswordResetVerificationReqDOM request);

  Future<PasswordSmsEmailVerifyResDom> verifySmsEmailOtp(
      PasswordSmsEmailVerifyReqDom request);

  Future<PasswordSmsEmailVerifyResDom> resendSmsEmailOtp(
      ResendSmsEmailOTPReqDOM request);

  Future<CommonGlobalResponse> passwordResetRequest(
      PasswordResetFinalRequestDOM request);

  Future<FetchUserEmail> fetchUserEmail(CommonGlobalRequest request);

  Future<EmailVerificationCodeRes> sendEmailVerificationCode(
      EmailVerificationCodeReq request);

  Future<AddUserEmailRes> addUserEmail(AddUserEmailReq request);

  Future<CreditCardDetailsResDom> getCardDetailsBillPay(
      CreditCardDetailsReqDom request);

  Future<UsdCurrencyRateResDom> getUsdRate(UsdCurrencyRateReqDom request);

  Future<OwnTransferResponseDOM> getCardBillPaymentResponse(
      CardBillPaymentRequestDom request);
  Future<CreditCardBeneficiaryResponseDom> getCreditCardBeneficiryListResponse(
      GlobalRequest request);

  Future<TransactionListResponseDom> getTransactionTypeListResponse(
      CommonGlobalRequest request);
  Future<TransactionLimitDetailsResDom> getTransactionLimitDetailsResponse(
      TransactionLimitDetailsReqDom request);

  Future<ModuleConfigurationResDom> getModuleConfiguration(
      ModuleConfigurationReqDom request);

  Future<CommonGlobalResponse> getChangePasswordResponse(
      PasswordChangeReqDom request);
  Future<CardSummaryByStatusResponseModel> getCardSummaryByStatusList(
      CardSummaryByStatusRequestModel request);

  Future<ChequeLeafResponse> geAccountChequeLeafList(
      GlobalRequestInnerModel request);

  Future<MicroContentResp> getMicrositeURL(GlobalRequestServiceType request);

  Future<MicrositeRedirectResp> getMicrositeRedirect(
      MicrositeRedirectReq request);

  Future<CommonGlobalResponse> getCardPINServiceResponse(
      CardPinResetChangeReq request);
  Future<OwnAccountSummeryResponse> getOwnAccountSummeryList(
      OwnAccountSummeryRequest request);

  Future<CommonGlobalResponse> getBiometricEnabled(
      BiometricStatusChangeRequest request);

  Future<AppLoginRes> getApplicationBiometricLogin(
      BiometricLoginRequest request);

  Future<AppLoginRes> getApplicationSixDigitLogin(
      SixDigitLoginDOM request);

  Future<InwardOutwardChequeResponse> getInwardOutwardChequeList(
      InwardOutwardChequeRequest request);
  Future<InwardOutwardChequeDetailsResponse> getInwardOutwardChequeImage(
      InwardOutwardChequeDetailsRequest request);

  Future<CommonGlobalResponse> getSignOut(CommonGlobalRequest request);

  Future<CardOfferResp> getSliderImages(CardOfferReq request);

  Future<MicrositeHistoryResp> getMicrositeHistory(
      GlobalRequestWithClientID request);

  Future<MicrositeCancelResp> getMicrositeCancel(MicrositeCancelReq request);

  Future<ChequeLeafListResponse> getChequeBookLeafListResponse(
      ChequeLeafListRequest request);
  Future<CommonGlobalResponse> getStopChequeRequestResponse(
      StopChequeRequest request);
  Future<CardLimitResponse> getCardCurrentLimitProfile(
      CardLimitRequest request);

  Future<CommonGlobalResponse> getCardCurrentLimitUpdate(
      CardLimitUpdateRequest request);

  Future<CommonHistoryResp> getHistoryList(CommonHistoryReq request);

  Future<CommonGlobalResponse> getAddAccountValidation(
      AddAccountValidationReq request);

  Future<CommonGlobalResponse> getAddAccount(AddAccountReq request);

  Future<SaveOrDeleteBeneficiaryResponse> getSaveOrDeleteBeneficiary(
      SaveOrDeleteBeneficiaryRequest request, String benFor);

  Future<ATMInfoResp?> loadAllATM(String type);

  Future<BranchInfoResp?> loadAllBranch(String type);

  Future<CommonGlobalResponse> uploadProfileImage(ProfileImageUpdReq type);

  Future<CurrencyRateRes> getCurrencyRate(CommonGlobalRequest type);

  Future<UserProfileResp> getUserProfileSetting(CommonGlobalRequest type);

  Future<CommonGlobalResponse> updateEcommerceProfileSetting(
      UpdateUserProfileReq type);

  Future<VirtualCardTypeResp> getVirtualCardType(CommonGlobalRequest type);

  Future<CardPromotionResp> getCardPromotion(CardPromotionReq type);

  Future<VirtualCardCustomerRes> getVirtualCustomerDetails(
      VirtualCardCustomerReq type);

  Future<CreateVirtualCardResp> createVirtualCard(CreateVirtualCardReq type);

  Future<VirtualCardListResp> getVirtualCard(CommonGlobalRequest type);

  Future<VirtualCardDetailResp> getVirtualCardDetail(VirtualCardDetailReq type);

  Future<CommonGlobalResponse> getVirtualCardPinUpdate(VirtualCardPinReq type);

  Future<UserProfileResult> getGetUserProfileResult(CommonGlobalRequest type);

  Future<CommonGlobalResponse> getActiveVirtualCard(
      VirtualCardActiveReq request);

  Future<MicroPaymentResp> getMicroSitePayment(MicroPaymentReq request);

  Future<QrPayloadParseResDom> getQrPayloadParseDom(
      QrPayloadParseReqDom request);

  Future<QrEmiStatusResDOM> getQrMerchantEmiStatus(QrEmiStatusReqDom request);

  Future<SendOTPRes> getQrMerchantOTP(QrEmiMerchantOtpReqDom request);

  Future<OwnTransferResponseDOM> getQRPaymentResponse(
      QrPaymentFinalReqDom request);

  Future<AirportServiceRequestListResponseDom> getAirportRequestedList(
      GlobalRequestInnerModel request, AirportServiceType serviceType);

  Future<CommonGlobalResponse> getAirportServiceRequestDOM(
    AirportRequestStopReq request,
  );

  Future<AirportServiceRequestDataDOM> getAirportServiceRequestData(
      GlobalRequestInnerModel request);

  Future<DynamicViewResp> getDynamicFormView(GlobalRequestServiceType request);

  Future<TaxReturnInfoResponse> getTaxInfoDetailsResponse(
      GlobalRequestInnerModel requestInnerModel);

  Future<TaxSummaryResponse> getTaxReturnSummaryResponse(
      GlobalRequestInnerModel requestInnerModel);

  Future<BinimoyUserExistResp> getBinimoyCheckUserExist(
      CommonGlobalRequest request);

  Future<BinimoyDeviceRegResp> getBinimoyRegisterDevice(
      BinimoyDeviceRegReq request);

  Future<AirportRequestResponseDom> getAirportServicePlaceRequest(
      AirportServiceRequestFinal request, AirportServiceType serviceType);

  Future<BannerModelResp> getLoginBanner(CommonGlobalRequest request);

  Future<UserIdRecoveryMobileResponseDOM> getVerifyMobileNoUserId(
      UserIdRecoveryMobileRequestDOM request);

  Future<UserIdRecoveryFinalResponseDOM> getRecoverUserIdResponse(
      UserIdRecoveryFinalRequestDOM request);

  Future<DeviceRegistrationResp> getBinimoyDeviceRegistration(
      DeviceRegistrationReq request);

  Future<BinimoyTransHistoryResp> getBinimoyTranHistory(
      BinimoyTransHistoryReq request);

  Future<BinimoyAccountDetaiResp> getBinimoyAccountDetail(
      GlobalRequest request);
  Future<BinimoyUserModel> getBinimoyUserDetails(GlobalRequest request);
  Future<RtpCreateResponseModel> getCreateRTPRequest(RTPRequestModel request);

  Future<AddExitingIDTPRespModel> addBinimoyExistingUser(
      AddExitingBinimoyReq request);

  Future<GlobalResponse> getBinimoyDirectFTResponse(
      BinimoyDirectPayRequestDOM request);

  Future<RtpListResponseModel> getRequestedRTPList(
      GlobalRequestInnerModel request);
  Future<CommonGlobalResponse> getRTPRequestAcceptRejectResponse(
      BinimoyAcceptRejectRtpDom request);
  Future<GlobalResponse> checkBinimoyValidMFS(CheckValidMFSReq request);

  Future<BinimoyResetPINResp> binimoyResetPIN(GlobalRequest request);

  Future<BinimoyChangePINResp> binimoyChangePIN(BinimoyChangePINReq request);

  Future<GlobalResponse> getAddBinimoyAccountResponse(
      BinimoyAddAccount request);

  Future<CommonGlobalResponse> getCreateBinimoyUser(CreateBinimoyReq request);

  Future<BinimoyProfileDetaiResp> getBinimoyProfileDetail(
      CommonGlobalRequest request);

  Future<CurrencyResponseDom> getCurrency(CurrencyRequestDom request);

  Future<SixDigitLoginPinRegisterResponseDOM> getSixDigitPinRegistrationPin(
      SixDigitLoginPinRegisterRequestDOM request);
  Future<CommonGlobalResponse> enableDisableSixDigitLogin(
      SixDigitLoginPinEnableRequestDOM request);

  Future<SelfRegVerifyAccountResp> getSelfRegVerifyAccount(
      SelfRegVerifyAccountReq request);

  Future<CommonGlobalResponse> getValidateSMSEmailOTP(
      SelfRegVerifyMobileRequest request);

  Future<CommonGlobalResponse> getRegistrationByAccountV2(
      RegistrationByAccountV2 request);

  Future<SendOtpBySmsEmailResp> getSendOtpBySmsEmail(
      SelfRegVerifyMobileRequest request);
}
