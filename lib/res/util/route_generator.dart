import 'package:flutter/cupertino.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/add_account_view.dart';
import 'package:mtb_smart_banking/views/accounts/statement_view.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/airport_service_new_request_screen.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/airport_service_terms_condition_screen.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/airport_service_upload_ticket_screen.dart';
import 'package:mtb_smart_banking/views/auth/ImagePickerExample.dart';
import 'package:mtb_smart_banking/views/auth/activation_key.dart';
import 'package:mtb_smart_banking/views/auth/change_password.dart';
import 'package:mtb_smart_banking/views/accounts/account_details_tranx_screen.dart';
import 'package:mtb_smart_banking/views/accounts/account_list_screen.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/pin_login_view.dart';
import 'package:mtb_smart_banking/views/auth/profile_photo.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/add_other_bank_card_screen.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/beneficiary_image_upload.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/card_beneficiary.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/account_beneficiary.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/add_mtb_beneficiary_screen.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/add_other_bank_account_screen.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/mfs_beneficiary.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/beneficiary_mfs_selection_widget.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_accept_rtp_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/add_binimoy_account_settings_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_account_settings.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_add_beneficiary.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_beneficiary.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_direct_pay_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_menu.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_profile.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_register_device_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_registration.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_request_to_pay_response_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_request_to_pay_screen.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_trans_history.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/card_status_change.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/screens/mtb_otherbank_credit_card_bill_payment.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/screens/own_card_bill_payment_screen.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/screens/card_limit_update_screen.dart';
import 'package:mtb_smart_banking/views/card_pin_service/screens/card_pin_change_reset_screen.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/reward_point_view.dart';
import 'package:mtb_smart_banking/views/cash_by_code/cash_by_code_generated.dart';
import 'package:mtb_smart_banking/views/cash_by_code/cash_by_code_request.dart';
import 'package:mtb_smart_banking/views/certificates/screens/loan_certificate_download_view.dart';
import 'package:mtb_smart_banking/views/certificates/screens/solvency_certificate_download_screen.dart';
import 'package:mtb_smart_banking/views/certificates/screens/solvency_certificate_new_download_screen.dart';
import 'package:mtb_smart_banking/views/certificates/screens/tax_deduction_certificate_screen.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/cheque_book_history.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/cheque_book_leaf_details.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/cheque_book_request_view.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/positive_pay_screen.dart';
import 'package:mtb_smart_banking/views/currency/currency_rate_view.dart';
import 'package:mtb_smart_banking/views/dashboard/views/agent_banking_view.dart';
import 'package:mtb_smart_banking/views/dashboard/views/atm_info_view.dart';
import 'package:mtb_smart_banking/views/dashboard/views/branch_info_view.dart';
import 'package:mtb_smart_banking/views/dashboard/views/priviledge_view.dart';
import 'package:mtb_smart_banking/views/donation/donation_institute.dart';
import 'package:mtb_smart_banking/views/donation/donation_payment.dart';
import 'package:mtb_smart_banking/views/dynamic_form/dynamic_form_list.dart';
import 'package:mtb_smart_banking/views/dynamic_form/dynamic_form_view.dart';
import 'package:mtb_smart_banking/views/fdr/fdr_select_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/inward_outward_cheque_details_screen.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/inward_outward_cheque_list_screen.dart';
import 'package:mtb_smart_banking/views/cheque_services/screens/stop_cheque_screen.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_search.dart';
import 'package:mtb_smart_banking/views/dashboard/views/explore_guest.dart';
import 'package:mtb_smart_banking/views/dashboard/views/support.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/fdr_account_details.dart';
import 'package:mtb_smart_banking/views/fdr_opening/fdr_dps_opening_terms_condition.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_product_details.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/history/account_history.dart';
import 'package:mtb_smart_banking/views/history/models/history_item.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/registration_mobile_verification_step_one.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/registration_user_info_input_step_three.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/registration_verify_mobile_otp.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/regstration_method_selection_step_two.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/simple_registration_successful.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/views/register_set_user_info.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/views/register_validate_otp.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/views/register_with_acc.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/views/register_with_card.dart';
import 'package:mtb_smart_banking/views/inbox_message/inbox_message_list.dart';
import 'package:mtb_smart_banking/views/loan_calculator/loan_calculator_view.dart';
import 'package:mtb_smart_banking/views/mfs/appbar_test_view.dart';
import 'package:mtb_smart_banking/views/microsite/microsite_content.dart';
import 'package:mtb_smart_banking/views/microsite/microsite_history.dart';
import 'package:mtb_smart_banking/views/microsite/microsite_payment.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_contact_list_screen.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_recharge.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/my_qr/my_qr_generator.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_Verification_dom.dart';
import 'package:mtb_smart_banking/views/password/screens/change_password_screen.dart';
import 'package:mtb_smart_banking/views/password/screens/common_success_failed_screen.dart';
import 'package:mtb_smart_banking/views/password/screens/forget_password_set_new_password_screen.dart';
import 'package:mtb_smart_banking/views/password/screens/forget_password_validation_screen.dart';
import 'package:mtb_smart_banking/views/password/screens/forget_password_verify_mobile_email_screen.dart';
import 'package:mtb_smart_banking/views/locale/language_switch.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_transfer.dart';
import 'package:mtb_smart_banking/views/account_info/fatca_declaration.dart';
import 'package:mtb_smart_banking/views/account_info/other_facilities.dart';
import 'package:mtb_smart_banking/views/address/address_communication.dart';
import 'package:mtb_smart_banking/views/address/address_detail.dart';
import 'package:mtb_smart_banking/views/address/address_permanent.dart';
import 'package:mtb_smart_banking/views/auth/app_login.dart';
import 'package:mtb_smart_banking/views/auth/otp_validation.dart';
import 'package:mtb_smart_banking/views/auth/signin_agent.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/offer_category_list_response.dart';
import 'package:mtb_smart_banking/views/card_offer/screens/card_offer_category_list_screen.dart';
import 'package:mtb_smart_banking/views/card_offer/screens/card_offer_category_wise_merchant_list_screen.dart';
import 'package:mtb_smart_banking/views/card_offer/screens/card_offer_webView_screen.dart';
import 'package:mtb_smart_banking/views/card_offer/screens/offer_promo_details_scren.dart';
import 'package:mtb_smart_banking/views/cards/card_available.dart';
import 'package:mtb_smart_banking/views/cards/card_detail.dart';
import 'package:mtb_smart_banking/views/cards/card_info_tab.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard.dart';
import 'package:mtb_smart_banking/views/employment/employment_detail.dart';
import 'package:mtb_smart_banking/views/employment/employment_finance.dart';
import 'package:mtb_smart_banking/views/error/404_error.dart';
import 'package:mtb_smart_banking/views/auth/signin.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_response_dom.dart';
import 'package:mtb_smart_banking/views/loan/screens/fdr_dps_list_for_loan_screen.dart';
import 'package:mtb_smart_banking/views/loan/screens/fdr_dps_loan_calculation_screen.dart';
import 'package:mtb_smart_banking/views/loan/screens/fdr_dps_loan_terms_condition_screen.dart';
import 'package:mtb_smart_banking/views/loan/screens/loan_againts_fdr_dps_screen.dart';
import 'package:mtb_smart_banking/views/loan/screens/loan_fdr_dps_success_screen.dart';
import 'package:mtb_smart_banking/views/loan/screens/loan_fdr_dps_summery_screen.dart';
import 'package:mtb_smart_banking/views/loan_info/loan_agreement.dart';
import 'package:mtb_smart_banking/views/loan_info/loan_list.dart';
import 'package:mtb_smart_banking/views/loan_info/loan_request.dart';
import 'package:mtb_smart_banking/views/miscellaneous/camera/capture_nid.dart';
import 'package:mtb_smart_banking/views/miscellaneous/camera/capture_picture.dart';
import 'package:mtb_smart_banking/views/nid/nid_capture.dart';
import 'package:mtb_smart_banking/views/nid/photo_capture.dart';
import 'package:mtb_smart_banking/views/nid/signature_capture.dart';
import 'package:mtb_smart_banking/views/nominee/nominee_address.dart';
import 'package:mtb_smart_banking/views/nominee/nominee_details.dart';
import 'package:mtb_smart_banking/views/nominee/nominee_nid.dart';
import 'package:mtb_smart_banking/views/nominee/nominee_photo.dart';
import 'package:mtb_smart_banking/views/pension_scheme/pension_schema_payment.dart';
import 'package:mtb_smart_banking/views/pension_scheme/pension_scheme_get_bill.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/product/product_cards.dart';
import 'package:mtb_smart_banking/views/product/products.dart';
import 'package:mtb_smart_banking/views/product/required_documents.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_parse_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/screens/qr_payment_card_screen.dart';
import 'package:mtb_smart_banking/views/qr_payment/screens/scan_to_pay_screen.dart';
import 'package:mtb_smart_banking/views/certificates/screens/sanchayapatra_certificate_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/school_fees/school_success_failed.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_invoice.dart';
import 'package:mtb_smart_banking/views/school_fees/school_terms_conditions.dart';
import 'package:mtb_smart_banking/views/tax_return/model/tax_return_info_response.dart';
import 'package:mtb_smart_banking/views/tax_return/tax_return_submit.dart';
import 'package:mtb_smart_banking/views/tax_return/tax_return_submit_details.dart';
import 'package:mtb_smart_banking/views/tax_return/tax_return_summary.dart';
import 'package:mtb_smart_banking/views/terms_condition/complete_kyc.dart';
import 'package:mtb_smart_banking/views/terms_condition/success_kyc.dart';
import 'package:mtb_smart_banking/views/terms_condition/success_loan.dart';
import 'package:mtb_smart_banking/views/terms_condition/terms_conditions.dart';
import 'package:mtb_smart_banking/views/toll_payment/add_vehicle_widget.dart';
import 'package:mtb_smart_banking/views/toll_payment/ekPass_Beneficiary_Selection.dart';
import 'package:mtb_smart_banking/views/toll_payment/ekPass_type_choose.dart';
import 'package:mtb_smart_banking/views/toll_payment/ekPass_wallet_trasnfer.dart';
import 'package:mtb_smart_banking/views/transaction_limits/screens/transactionlimitsscreen.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/transaction_tracker_monthwise_screen.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/transaction_tracker_screem.dart';
import 'package:mtb_smart_banking/views/transfer/OtherMTBAccountCardTransfer.dart';
import 'package:mtb_smart_banking/views/transfer/OwnAccountCardTransfer.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/fast_fund_transfer.dart';
import 'package:mtb_smart_banking/views/transfer/other_bank_transfer_screen.dart';
import 'package:mtb_smart_banking/views/user_profile/screens/enable_disable_ecommerce_status.dart';
import 'package:mtb_smart_banking/views/user_profile/screens/switch_profile_model.dart';
import 'package:mtb_smart_banking/views/user_profile/screens/update_profile_email.dart';
import 'package:mtb_smart_banking/views/users/screens/forget_user_id_verify_screen.dart';
import 'package:mtb_smart_banking/views/users/screens/user_list.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/my_virtual_card.dart';
import 'package:mtb_smart_banking/views/virtual_card/virtual_card_active.dart';
import 'package:mtb_smart_banking/views/virtual_card/virtual_card_customer.dart';
import 'package:mtb_smart_banking/views/virtual_card/virtual_card_pin_change.dart';
import 'package:mtb_smart_banking/views/virtual_card/virtual_card_terms_view.dart';
import 'package:mtb_smart_banking/views/virtual_card/virtual_card_view.dart';
import 'package:tuple/tuple.dart';

class RouteGenerator {
  static String _lastRoute = "/";
  static String get lastRoute => _lastRoute;

  static Route<dynamic> generateRoute(RouteSettings settings) {
    _lastRoute = settings.name!;

    final args = settings.arguments;
    Widget stw = const Error404Screen();
    switch (settings.name) {
      case 'UserList':
        stw = const UserList();
        break;
      case '/Products':
        stw = const Products();
        break;
      case '/ProductCards':
        stw = ProductCards(
          subProducts: args as List<SubProduct>,
        );
        break;
      case '/SchoolSuccessFailed':
        stw = const SchoolSuccessFailed();
        break;
      case 'SchoolTermsConditions':
        stw = SchoolTermsConditions(
          type: args as String,
        );
        break;
      case '/RequiredDocuments':
        stw = const RequiredDocuments();
        break;
      case '/SignIn':
        stw = const SignIn();
        break;
      case '/ChangePassword':
        stw = const ChangePassword();
        break;
      case '/DashboardView':
        stw = const DashboardView();
        break;
      case 'AppLogin':
        stw = const AppLogin();
        break;
      case '/SignInAgent':
        stw = const SignInAgent();
        break;
      case '/OTPValidation':
        stw = const OTPValidation();
        break;
      case '/NIDCapture':
        stw = const NIDCapture();
        break;
      case '/TaxReturnSubmit':
        stw = const TaxReturnSubmit();
        break;
      case '/TaxReturnSummary':
        stw = const TaxReturnSummary();
        break;
      case '/TaxReturnSubmitDetails':
        stw = TaxReturnSubmitDetails(taxSubmitInfo: args as TaxSubmitInfo);
        break;
      case '/RegistrationMobileVerificationStepOne':
        stw = const RegistrationMobileVerificationStepOne();
        break;
      case '/RegistrationVerifyMobileOtp':
        stw = RegistrationVerifyMobileOtp(
          otpData: args as SelfRegistrationInfo,
        );
        break;
      case '/RegstrationMethodSelectionStepTwo':
        stw = RegstrationMethodSelectionStepTwo(
            registrationInfo: args as SelfRegistrationInfo);
        break;
      case '/RegistrationUserInfoInputStepThree':
        stw = RegistrationUserInfoInputStepThree(
            registrationInfo: args as SelfRegistrationInfo);
        break;

      case '/SimpleRegistrationSuccessfulPage':
        stw = const SimpleRegistrationSuccessfulPage();
        break;

      case '/PhotoCapture':
        stw = const PhotoCapture();
        break;
      case '/SignatureCapture':
        stw = const SignatureCapture();
        break;
      case '/EmploymentDetail':
        stw = const EmploymentDetail();
        break;
      case '/EmploymentFinance':
        stw = const EmploymentFinance();
        break;
      case '/AddressDetails':
        stw = const AddressDetails();
        break;
      case '/AddressPermanent':
        stw = const AddressPermanent();
        break;
      case '/AddressCommunication':
        stw = const AddressCommunication();
        break;
      case '/OtherFacilities':
        stw = const OtherFacilities();
        break;
      case '/FatcaDeclaration':
        stw = const FatcaDeclaration();
        break;
      case '/NomineeNID':
        stw = const NomineeNID();
        break;
      case '/NomineeDetails':
        stw = const NomineeDetails();
        break;
      case '/NomineePhoto':
        stw = const NomineePhoto();
        break;
      case '/NomineeAddress':
        stw = const NomineeAddress();
        break;
      case '/TermsConditions':
        stw = const TermsConditions();
        break;
      case '/CapturePicture':
        stw = const CapturePicture();
        break;
      case '/CaptureNid':
        stw = const CaptureNid();
        break;
      case '/LoanAgreement':
        stw = const LoanAgreement();
        break;
      case '/SuccessKYC':
        stw = const SuccessKYC();
        break;
      case '/CompleteKYC':
        stw = const CompleteKYC();
        break;
      case '/LoanRequest':
        stw = const LoanRequest();
        break;
      case '/LoanList':
        stw = const LoanList();
        break;
      case '/SuccessLoan':
        stw = const SuccessLoan();
        break;
      case '/OwnAccountCardTransfer':
        stw = const OwnAccountCardTransfer();
        break;
      case '/CardStatusChangeWidget':
        stw = CardStatusChangeWidget(
            cardStatusAction: args as CardStatusAction); //Card Activation
        break;
      case '/OtherMTBAccountCardTransfer':
        stw = OtherMTBAccountCardTransfer(
          type: "FromOneTime",
        );
        break;
      case '/OtherSavedMTBAccountCardTransfer':
        stw = OtherMTBAccountCardTransfer(
          type: "FromSaved",
        );
        break;
      case '/MFSTransfer':
        stw = MFSTransfer(
          type: 'MFSMenu',
        );
        break;
      case '/MFSTransferFromBenList':
        stw = MFSTransfer(
          type: 'BenList',
        );
        break;
      case '/CashByCodeRequest':
        stw = const CashByCodeRequest();
        break;
      case '/CashByCodeGeneratedScreen':
        stw = CashByCodeGeneratedScreen(
            selectedCashByCodeData:
                args as Tuple4<String, String, String, String>);
        break;
      case '/FdrSelectionWidget':
        stw = const FdrSelectionWidget();
        break;
      case '/DpsSelectionWidget':
        stw = const DpsSelectionWidget();
        break;
      case '/FdrDpsOpeningTermCondition':
        stw = FdrDpsOpeningTermCondition(
            depositCreationInfo: args as FdrCreationInfo);
        break;
      case '/CardListInfo':
        stw = const CardListInfo();
        break;
      case '/CardAvailable':
        stw = const CardAvailable();
        break;
      case '/CardInfoTab':
        stw = CardInfoTab(
          cardType: args as String,
        );
        break;
      case '/CardDetailInfo':
        stw = CardDetailTab(cardType: args as String);
        break;
      case '/TransactionTracker':
        stw = const TransactionTrackerScreen();
        break;
      case '/MfsBeneficiarySelectionWidget':
        stw = const MfsBeneficiarySelectionWidget();
        break;
      case '/MfsBeneficiaryAddWidget':
        stw = const MfsBeneficiaryAddWidget();
        break;
      case '/AddVehicleWidget':
        stw = AddVehicleWidget(withAccount: args as bool);
        break;
      case '/EkPassWalletTransfer':
        stw = const EkPassWalletTransfer();
        break;
      case '/EkPassTypeChoose':
        stw = const EkPassTypeChoose();
        break;
      case '/EkpassBeneficiarySelection':
        stw = const EkpassBeneficiarySelection();
        break;
      case '/FdrDpsListForLoan':
        stw = const FdrDpsListForLoan();
        break;
      case '/DpsProductDetails':
        stw = DpsProductDetails(
          selectedFdrData: args as Tuple7<String, double, int, AccInfoList,
              double, List<AccountInfoModel>, ProductInfoModel>,
        );
        break;
      case '/FdrAccountDetails':
        stw = FdrAccountDetails(depositCreationInfo: args as FdrCreationInfo);
        break;
      case '/FdrDpsLoanCalculatorScreen':
        stw = FdrDpsLoanCalculatorScreen(
          selectedLoanData: args as Tuple3<String, double, String>,
        );
        break;
      case '/FdrDpsTermConditionScreen':
        stw = FdrDpsTermConditionScreen(
          loanData: args as LoanRequestData,
        );
        break;
      case '/LoanFdrDpsSuccessScreen':
        stw = LoanFdrDpsSuccessScreen(
          loanSuccessResponse: args as LoanFdrDpsResponseData,
        );
        break;
      case '/LoanFdrDpsSummeryScreen':
        stw = LoanFdrDpsSummeryScreen(
          loanData: args as LoanRequestData,
        );
        break;
      case '/LoanAgaintsFdrDpsScreen':
        stw = const LoanAgaintsFdrDpsScreen();
      case '/TransactionTrackerMonthwiseScreen':
        stw = const TransactionTrackerMonthwiseScreen();
        break;
      case '/ImagePickerExample':
        stw = ImagePickerExample();
        break;
      case '/MobileRecharge':
        stw = MobileRecharge(
            selectedTopUpData:
                args as Tuple6<String, String, String, String, String, String>);
        break;
      case '/MobileContactsScreen':
        stw = const MobileContactsScreen();
        break;
      case '/SanchayapatraCertificateDownload':
        stw = const SanchayapatraCertificateDownload();
        break;
      case '/CardOfferCategoryListScreen':
        stw = const CardOfferCategoryListScreen();
        break;
      case '/CardOfferPromoDetailsScreen':
        stw = CardOfferPromoDetailsScreen(
          promoImages: args as PromoImages,
        );
        break;
      case '/CardOfferCategoryWiseMerchantListScreen':
        stw = CardOfferCategoryWiseMerchantListScreen(
          categoryList: args as CategoryList,
        );
        break;
      case '/CardOfferWebviewScreen':
        stw = const CardOfferWebviewScreen();
        break;
      case '/OtherBankTransferScreen':
        stw = OtherBankTransferScreen(
          type: 'FromOneTime',
        );
        break;
      case '/OtherBankTransferScreenFromSave':
        stw = OtherBankTransferScreen(
          type: 'FromSave',
        );
        break;
      case '/PensionSchemeGetBill':
        stw = const PensionSchemeGetBill();
        break;
      case '/PensionSchemaPaymentScreen':
        stw = const PensionSchemaPaymentScreen();
        break;
      case '/EnableUserAccountsEcommerceStatusScreen':
        stw =
            EnableUserAccountsEcommerceStatusScreen(enableStatus: args as bool);
        break;
      case '/AccountListScreen':
        stw = const AccountListScreen();
        break;
      case '/AccountDetailsTrnxScreen':
        stw = AccountDetailsTrnxScreen(
          selectedAccount: args as AccountData,
        );
        break;
      case '/SwitchProfileMode':
        stw = SwitchProfileMode(
          userEnable: args as bool,
        );
        break;
      case '/ForgetPasswordValidationScreen':
        stw = ForgetPasswordValidationScreen();
        break;
      case '/ForgetPasswordVerifyMobileEmailScreen':
        stw = ForgetPasswordVerifyMobileEmailScreen(
          otpData: args as PasswordResetVerificationResData,
        );
        break;

      case '/ForgetPasswordSetNewPasswordScreen':
        stw = ForgetPasswordSetNewPasswordScreen(
          otpData: args as PasswordResetVerificationResData,
        );
        break;
      case '/CommonSuccessFailedScreen':
        stw = CommonSuccessFailedScreen(
          data: args as SuccessFailedDom,
        );
        break;
      case '/UpdateProfileEmail':
        stw = const UpdateProfileEmail();
        break;
      case '/LanguageSwitch':
        stw = const LanguageSwitch();
        break;
      case '/OwnCardBillPaymentScreen':
        stw = OwnCardBillPaymentScreen(
          cardSummaryData: args as CardSummaryData?,
        );
        break;
      case '/MtbCardBillPaymentScreen':
        stw = MtbOtherbankCreditCardBillPaymentScreen(
          beneficiaryFor: 'MTBCREDITCARD',
        );
        break;
      case '/OtherBankCardBillPaymentScreen':
        stw = MtbOtherbankCreditCardBillPaymentScreen(
          beneficiaryFor: 'OTHERBANKCREDITCARD',
        );
        break;
      case '/Transactionlimitsscreen':
        stw = const Transactionlimitsscreen();
        break;
      case '/ChangePasswordScreen':
        stw = const ChangePasswordScreen();
        break;
      case '/CardPinChangeResetScreen':
        stw = const CardPinChangeResetScreen();
        break;
      case '/ServiceInstitute':
        stw = SchoolFeesInstitute(
            service: args as Tuple3<String, String, String>);
        break;
      case '/SchoolFeesInvoice':
        stw = SchoolFeesInvoice(service: args as Tuple2<String, String>);
        break;
      case '/SchoolFeesPayment':
        stw = SchoolFeesPayment(service: args as Tuple2<String, String>);
        break;
      case '/MicrositeHistory':
        stw = MicrositeHistory(
            service: args as Tuple4<String, String, String, String>);
        break;
      case '/MicrositeRegistration':
        stw = MicrositeContent(
            args: Tuple3(
                MicroContentRespData(
                    url: "http://124.109.105.40:8912/onboard/initialize"),
                "REGISTER",
                "MTB Self-Registration"));
        break;
      case '/MicrositeContent':
        stw = MicrositeContent(
            args: args as Tuple3<MicroContentRespData, String, String>);
        break;
      case '/MicrositePayment':
        stw = MicrositePayment(
            service: args as Tuple2<MicrositeRedirectResp, String>);
        break;
      case '/InWardCheque':
        stw = InwardOutwardChequeListScreen(
          chequeType: ChequeType.InWard,
        );
        break;
      case '/OutWardCheque':
        stw = InwardOutwardChequeListScreen(
          chequeType: ChequeType.OutWard,
        );
        break;
      case '/InwardOutwardChequeDetailsScreen':
        stw = InwardOutwardChequeDetailsScreen(
            chequeData:
                args as Tuple2<InwardOutwardChequeResponseData, String>);
        break;
      case '/DashboardSearch':
        stw = const DashboardSearch();
        break;
      case '/PositivePayScreen':
        stw = const PositivePayScreen();
        break;
      case '/ProfilePhoto':
        stw = ProfilePhoto(
          base64ProfileImage: args as String,
        );
        break;
      case '/BeneficiaryImageUpload':
        stw = BeneficiaryImageUpload(
          base64ProfileImage: args as String,
          beneficiaryIdStr: args,
          beneficiaryTypeStr: args,
        );
        break;
      case '/ExploreGuestView':
        stw = const ExploreGuestView();
        break;
      case '/SupportView':
        stw = const SupportView();
        break;
      case '/StopChequeScreen':
        stw = const StopChequeScreen();
        break;
      case '/CardLimitUpdateScreen':
        stw = const CardLimitUpdateScreen();
      case '/AccountBeneficiary':
        stw = const AccountBeneficiary();
        break;
      case '/MFSBeneficiary':
        stw = const MFSBeneficiary();
        break;
      case '/AccountHistory':
        stw = AccountHistory(
          historyItem: args as HistoryItem,
        );
        break;
      case '/AddAccountView':
        stw = const AddAccountView();
        break;
      case '/ChequebookRequestView':
        stw = const ChequebookRequestView();
        break;
      case '/ChequebookHistoryView':
        stw = const ChequebookHistoryView();
        break;
      case '/ChequebookLeafDetails':
        stw = ChequebookLeafDetails(
            checquebookInfo: args as Tuple2<String, String>);
        break;
      case '/AddMtbBeneficiaryScreen':
        stw = const AddMtbBeneficiaryScreen();
        break;
      case '/AddOtherBankAccountScreen':
        stw = const AddOtherBankAccountScreen();
        break;
      case '/AddOtherBankCardScreen':
        stw = const AddOtherBankCardScreen();
        break;
      case '/CardBeneficiary':
        stw = const CardBeneficiary();
        break;
      case '/AtmInfoView':
        stw = const AtmInfoView();
        break;
      case '/BranchInfoView':
        stw = const BranchInfoView();
        break;
      case '/PriviledgeView':
        stw = const PriviledgeView();
        break;
      case '/StatementView':
        stw = StatementView(
          type: args as String,
        );
        break;
      case '/CurrencyRateView':
        stw = const CurrencyRateView();
        break;

      case '/DonationPayment':
        stw = DonationPayment(
          instituteInfo: args as TransferTypeResponseData,
        );
        break;
      case '/DonationInstitute':
        stw =
            DonationInstitute(service: args as Tuple3<String, String, String>);
        break;
      case '/FastFundTransfer':
        stw = const FastFundTransfer();
        break;
      case '/VirtualCardView':
        stw = const VirtualCardView();
        break;
      case '/VirtualCardTermsView':
        stw = VirtualCardTermsView(
            args: args as Tuple3<CardType, CardProducts, AccountInfoData?>);
        break;
      case '/VirtualCardCustomer':
        stw = VirtualCardCustomer(
            args: args as Tuple3<CardType, CardProducts, AccountInfoData?>);
        break;
      case '/MyVirtualCard':
        stw = const MyVirtualCard();
        break;
      case '/RewardPointView':
        stw = const RewardPointView();
        break;
      case '/VirtualCardActive':
        stw = const VirtualCardActive();
        break;
      case '/VirtualCardPinChange':
        stw = VirtualCardPinChange(
          data: args as VirtualCardListRespData,
        );
        break;
      case '/DynamicFormList':
        stw = DynamicFormList(service: args as Tuple2<String, String>);
        break;
      case '/DynamicFormView':
        stw = DynamicFormView(service: args as Tuple2<String, String>);
        break;
      case '/QrPaymentCardScreent':
        stw = QrPaymentCardScreent(
          qrPayLoadDOM: args as QrPayloadParseResData,
        );
        break;
      case '/ScanToPayScreen':
        stw = const ScanToPayScreen();
        break;
      case '/LoanCalculatorView':
        stw = const LoanCalculatorView();
        break;
      case '/MyQRCodeGenerator':
        stw = const MyQRCodeGenerator();
        break;

      case '/PicknDropServiceRequestListScreen':
        stw = AirportServiceRequestListScreen(
          airportServiceType: AirportServiceType.airportPicknDrop,
        );
        break;
      case '/MeetnGreetServiceRequestListScreen':
        stw = AirportServiceRequestListScreen(
          airportServiceType: AirportServiceType.airportMeetnGreet,
        );
        break;
      case '/AirportServiceTermsConditionScreen':
        stw = AirportServiceTermsConditionScreen(
          airportServiceType: (args as Set).first as AirportServiceType,
        );
        break;
      case '/AirportServiceNewRequestScreen':
        stw = AirportServiceNewRequestScreen(
          airportServiceType: (args as Set).first as AirportServiceType,
        );
        break;
      case '/AirportServiceUploadTicketScreen':
        stw = AirportServiceUploadTicketScreen(
          airportServiceType: ((args as Set).first as Tuple2).item1,
          airportServiceRequestFinalData: ((args).first as Tuple2).item2,
        );
        break;
      case '/TaxDeductionCertificateScreen':
        stw = const TaxDeductionCertificateScreen();
        break;
      case '/BinimoyMenu':
        stw = BinimoyMenu(services: args as Tuple3<String, String, String>);
        break;
      case '/BinimoyRegisterDeviceScreen':
        stw = BinimoyRegisterDeviceScreen(
            services: args as Tuple3<String, String, String>);
        break;
      case '/ForgetUserIdVerifyScreen':
        stw = const ForgetUserIdVerifyScreen();
        break;
      case '/BinimoyBeneficiary':
        stw = const BinimoyBeneficiary();
        break;
      case '/BinimoyProfile':
        stw = const BinimoyProfile();
        break;
      case '/BinimoyDirectPayScreen':
        stw = const BinimoyDirectPayScreen();
        break;
      case '/BinimoyRequestToPayRequestScreen':
        stw = const BinimoyRequestToPayRequestScreen();
        break;
      case '/BinimoyRequestToPayResponseScreen':
        stw = const BinimoyRequestToPayResponseScreen();
        break;
      case '/BinimoyAcceptRtpScreen':
        stw = BinimoyAcceptRtpScreen(
          selectedRtpRequest: args as RtpRequestListSingleModel,
        );
      case '/BinimoyAccountSettingsScreen':
        stw = BinimoyAccountSettingsScreen(
            services: args as Tuple3<String, String, String>);
        break;
      case '/AddBinimoyAccountSettingsScreen':
        stw = AddBinimoyAccountSettingsScreen(
            services: args as Tuple3<String, String, String>);
        break;
      case '/SolvencyCertificateDownloadScreen':
        stw = const SolvencyCertificateDownloadScreen();
        break;
      case '/BinimoyRegistration':
        stw = const BinimoyRegistration();
        break;
      case '/BinimoyAddBeneficiary':
        stw = const BinimoyAddBeneficiary();
        break;
      case '/BinimoyTransHistory':
        stw = const BinimoyTransHistory();
        break;
      case '/SolvencyCertificateNewDownloadScreen':
        stw = const SolvencyCertificateNewDownloadScreen();
        break;
      case '/ActivationKey':
        stw = ActivationKey(
          args: args as Tuple4<String, List<NameValuePairModel>, String?,
              Tuple2<AppLoginData, String>>,
        );
      case '/AppbarTestView':
        stw = const AppbarTestView();
        break;
      case '/AgentBankingView':
        stw = const AgentBankingView();
        break;
      case '/InboxMessageList':
        stw = InboxMessageList();
        break;
      case '/LoanCertificateDownloadView':
        stw = const LoanCertificateDownloadView();
        break;
      case '/PinLoginView':
        stw = const PinLoginView();
        break;
      case '/RegisterWithAcc':
        stw = const RegisterWithAcc();
        break;
      case '/RegisterWithCard':
        stw = const RegisterWithCard();
        break;
      case '/RegisterValidateOtp':
        stw = RegisterValidateOtp(args: args as SelfRegVerifyMobileRequestData);
        break;
      case '/RegisterSetUserInfo':
        stw =  RegisterSetUserInfo(selfRegistrationReferenceNo: args as String);
        break;
      default:
        stw = const Error404Screen();
        break;
    }
    return CupertinoPageRoute(builder: (_) => stw);

    // return PageRouteBuilder(
    //   pageBuilder: (context, animation, secondaryAnimation) => stw,
    //   transitionsBuilder: (context, animation, secondaryAnimation, child) {
    //     const begin = Offset(0.0, 1.0)   ;
    //     const end = Offset.zero;
    //     const curve = Curves.ease;

    //     final tween = Tween(begin: begin, end: end);
    //     final curvedAnimation = CurvedAnimation(
    //       parent: animation,
    //       curve: curve,
    //     );

    //     return SlideTransition(
    //       position: tween.animate(curvedAnimation),
    //       child: child,
    //     );
    //   },
    //   transitionDuration: const Duration(milliseconds: 500),
    // );
  }
}
