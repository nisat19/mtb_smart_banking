/*
 * Contributed By Arifur 
 *  *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:http/http.dart';
import 'package:mtb_smart_banking/services/service_hepler.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_details_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/add_account_models.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_response.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_request_stop_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_data.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_final.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_list_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/auth/model/banner_model.dart';
import 'package:mtb_smart_banking/views/auth/model/biometric_login_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/change_password.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_enable_dom.dart';
import 'package:mtb_smart_banking/views/auth/model/six_digit_login_pin_register_dom.dart';
import 'package:mtb_smart_banking/views/beneficiary/model/uoload_beneficiary_image_request.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_accept_reject_rtp_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_default_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_direct_pay_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_add_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_rtp_request_list_dom.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_set_default_account_req_response.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_user_model.dart';
import 'package:mtb_smart_banking/views/binimoy/model/rtp_request_dom.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_status_change_req_response.dart';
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
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_book_summary_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_list_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_details_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/inward_outward_cheque_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_request.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/own_account_summery_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/positive_pay_request_response.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/stop_cheque_request_dom.dart';
import 'package:mtb_smart_banking/views/currency/model/currency_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/card_offfer.dart';
import 'package:mtb_smart_banking/views/dashboard/models/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/models/profile_image.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/biometric_status_change_request.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/models/profile_setting.dart';
import 'package:mtb_smart_banking/views/dynamic_form/model/dynamic_form_model.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/account_product_banking_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/create_advice_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/history/models/history_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_name_complete_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/last_topup_response.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/topup_bundle_request.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/model/topup_bundle_response.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/module_configuration_res_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_change_req_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_Verification_dom.dart';
import 'package:mtb_smart_banking/views/password/models/password_reset_final_request.dart';
import 'package:mtb_smart_banking/views/password/models/password_sms_email_verify_dom.dart';
import 'package:mtb_smart_banking/views/mfs/model/fund_transfer.dart';
import 'package:mtb_smart_banking/views/mfs/model/mfs_list.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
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
import 'package:mtb_smart_banking/services/api_services.dart';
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
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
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
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_download_request.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_download_response.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_summary_response.dart';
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
import 'package:mtb_smart_banking/views/toll_payment/data_model/beneficiary_formdata_request_response.dart';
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

import '../views/cash_by_code/model/cash_by_code_generate_request.dart';
import '../views/cash_by_code/model/cash_by_code_generate_response.dart';

class APIServiceImpl extends APIServices {
  String endpoint = GlobalConfiguration().getValue('base_url');

  String getBaseUri() {
    return GlobalConfiguration().get("IS_PRODUCTION") ? "IBMWTCS" : "IBAPP";
  }

  Future<Map<String, String>> get getReqHeader async {
    return {
      'Authorization': Platform.isAndroid
          ? await GlobalConfiguration()
              .getValue('base_auth')
              .toString()
              .decrypted()
          : await GlobalConfiguration()
              .getValue('base_auth_ios')
              .toString()
              .decrypted(),
      'Content-Type': 'application/json'
    };
  }

  @override
  Future<List<UserModel>> getUsers() async {
    Response response =
        await get(Uri.parse('https://reqres.in/api/users?page2'));

    if (response.statusCode == 200) {
      final List result = jsonDecode(response.body)['data'];
      return result.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception(response.reasonPhrase);
    }
  }

  @override
  Future<List<ResponseData>> getDivisionList(DivisionRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetDivision'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        AddressResponse data =
            AddressResponse.fromJson(jsonDecode(response.body));
        return data.data!
            .map((e) => ResponseData(code: e.code, name: e.name))
            .toList();
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<List<ResponseData>> getDistrictList(DistrictRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetDistrict'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        AddressResponse data =
            AddressResponse.fromJson(jsonDecode(response.body));
        return data.data!
            .map((e) => ResponseData(code: e.code, name: e.name))
            .toList();
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<List<ResponseData>> getPostList(PostRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetPost'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        AddressResponse data =
            AddressResponse.fromJson(jsonDecode(response.body));
        if (data.data != null && data.data!.isNotEmpty) {
          return data.data!
              .map((e) => ResponseData(code: e.code, name: e.name))
              .toList();
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<List<ResponseData>> getThanaList(ThanaRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetThana'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        AddressResponse data =
            AddressResponse.fromJson(jsonDecode(response.body));
        return data.data!
            .map((e) => ResponseData(code: e.code, name: e.name))
            .toList();
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<OTPResponse> getCustomerOTP(OTPRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/VerifyCustomer'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final OTPResponse result =
            OTPResponse.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return OTPResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return OTPResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<StepperOneResponse> verifyCustomerOTP(
      VerifyCustomerOTPReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/VerifyCustomerOTP'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final StepperOneResponse result =
            StepperOneResponse.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return StepperOneResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return StepperOneResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UploadDocumentRes> reqUploadDocument(UploadDocumentReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadDocument'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final UploadDocumentRes result =
            UploadDocumentRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return UploadDocumentRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UploadDocumentRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UploadDocumentRes> uploadPersonalInfo(
      UploadPersonalInfo request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadOBCustomerPersonalInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final UploadDocumentRes result =
            UploadDocumentRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return UploadDocumentRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UploadDocumentRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UploadDocumentRes> uploadAddressInfo(
      CustomerAddressInfoReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadOBCustomerAddressInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final UploadDocumentRes result =
            UploadDocumentRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return UploadDocumentRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UploadDocumentRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<OtherInfoResp> uploadOtherInfo(CustomerOtherInfoReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadOBCustomerOtherInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final OtherInfoResp result =
            OtherInfoResp.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return OtherInfoResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return OtherInfoResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UploadDocumentRes> uploadFatcaInfo(CustomerFATCAReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadOBCustomerFATCAInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final UploadDocumentRes result =
            UploadDocumentRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return UploadDocumentRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UploadDocumentRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<SignatureResp> uploadNomineeInfo(NomineeInfoReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/UploadOBCustomerNomineeInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final SignatureResp result =
            SignatureResp.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return SignatureResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            document: []);
      }
    } on Exception catch (_) {
      return SignatureResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          document: []);
    }
  }

  @override
  Future<List<AccountData>> getAccountSummary(
      GlobalRequestServiceType request) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/GetAccountSummary";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        AccountSummary data =
            AccountSummary.fromJson(jsonDecode(response.body));
        if (data.globalResponse != null &&
            data.globalResponse!.isValid! &&
            data.data!.isNotEmpty) {
          return await ServiceHepler.getDeceyptedAccountList(data.data!);
        }
      }
      return [];
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<NomineeNIDRes> getNIDSummary(NomineeNIDReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/GetNidVerification'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final NomineeNIDRes result =
            NomineeNIDRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return NomineeNIDRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return NomineeNIDRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<Tuple2<List<AccountInfoData>, String>> getTransferableAccounts(
      SourceAccountReq request) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/SourceAccountCombo";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        SourceAccountRes data =
            SourceAccountRes.fromJson(jsonDecode(response.body));
        if (data.data != null && data.data!.isNotEmpty) {
          return Tuple2(data.data!, '');
        } else {
          return Tuple2(
              [], await data.globalResponse!.executionMessage!.decrypted());
        }
      }
      return const Tuple2([], 'Error Occurred');
    } on Exception catch (_) {
      return const Tuple2([], 'Error Occurred');
    }
  }

  @override
  Future<InstituteModel?> getInstitues(InstituteReq request) async {
    try {
      String url = "/IBMWPaybills/api/paybills/getInstitutes";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return InstituteModel.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<InstituteDetailRes> getInstituteDetail(
      InstituteDetailReq request) async {
    try {
      String url = "/IBMWPaybills/api/paybills/getInstituteDetail";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return InstituteDetailRes.fromJson(jsonDecode(response.body));
      }
      return InstituteDetailRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    } on Exception catch (_) {
      return InstituteDetailRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    }
  }

  @override
  Future<FeesGetBillRes> getFeesGetBill(
      FeesGetBillReq request, bool isDynamic) async {
    try {
      String url = "/IBMWPaybills/api/paybills/getbill";
      if (isDynamic) {
        url = "/IBMWAcctService/api/SubmitFormModule";
      }

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return FeesGetBillRes.fromJson(jsonDecode(response.body));
      }
      return FeesGetBillRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    } on Exception catch (_) {
      return FeesGetBillRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    }
  }

  @override
  Future<Tuple2<List<SourceCardData>, String>> getTransferableCards(
      SourceCardReq request) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/GetCardSummary";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        SourceCardRes data = SourceCardRes.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid! &&
            data.data != null &&
            data.data!.isNotEmpty) {
          return Tuple2(data.data!, "");
        } else {
          return Tuple2(
              [],
              await AppHelper.getDecrypted(
                  data.globalResponse!.executionMessage!));
        }
      } else {
        return const Tuple2([], "Error Occurred");
      }
    } on Exception catch (_) {
      return const Tuple2([], "Error Occurred");
    }
  }

  @override
  Future<CardBalanceResponse?> getCardBalance(
      CardBalanceRequest request) async {
    try {
      String url = "/IBMWCardService/cardService/GetCardBalance";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardBalanceResponse.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<FeesPaymentRes?> getFeesGetPayment(FeesPaymentReq request) async {
    try {
      String url = "/IBMWPaybills/api/paybills/payment";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return FeesPaymentRes.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<ReceiptDownloadRes?> getFeesDownloadInvoice(
      ReceiptDownloadReq request) async {
    try {
      String url = "/IBMWReport/api/download/getreceipt";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        ReceiptDownloadRes data =
            ReceiptDownloadRes.fromJson(jsonDecode(response.body));
        if (data.globalResponse != null && data.globalResponse!.isValid!) {
          return data;
        }
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<SendOTPRes> getFeesOTP(SendOTPReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/SendOtp'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final SendOTPRes result =
            SendOTPRes.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return SendOTPRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return SendOTPRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<GetCardServiceChargeResponseDOM> getCardServiceCharge(
      GetCardServiceChargeRequestDOM request) async {
    try {
      String url = "/IBMWCardService/cardService/GetCardServiceCharge";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        GetCardServiceChargeResponseDOM data =
            GetCardServiceChargeResponseDOM.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return GetCardServiceChargeResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return GetCardServiceChargeResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<OwnTransferResponseDOM> getOwnTransferResponse(
      OwnTransferRequestDOM request) async {
    try {
      String url = "/IBMWTXN/api/transaction/fundTransfer";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        OwnTransferResponseDOM data =
            OwnTransferResponseDOM.fromJson(jsonDecode(response.body));
        return data;
      }
      return OwnTransferResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    } on Exception catch (_) {
      return OwnTransferResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<List<BranchData>> getBranchList(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetMtbBranchList'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        BranchListModel data =
            BranchListModel.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid! && data.data != null) {
          return data.data!;
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<List<PurposeData>> getPurposeList(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetPurpose'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        PurposeListModel data =
            PurposeListModel.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid! && data.data != null) {
          return data.data!;
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<List<RelationData>> getRelationList(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetRelation'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        RelationListModel data =
            RelationListModel.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid! && data.data != null) {
          return data.data!;
        } else {
          return [];
        }
      } else {
        return [];
      }
    } on Exception catch (_) {
      return [];
    }
  }

  @override
  Future<MTBOtherAccountBeneficiaryResponseDOM> getMtbAccountBeneficiary(
      MTBOtherAccountBeneficiaryRequestDOM request) async {
    try {
      String url = "$endpoint/IBMWBeneficiary/api/Beneficiary/GetBeneficiary";

      Response response = await post(
        Uri.parse(url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        MTBOtherAccountBeneficiaryResponseDOM data =
            MTBOtherAccountBeneficiaryResponseDOM.fromJson(
                jsonDecode(response.body));
        return data;
      }
      return MTBOtherAccountBeneficiaryResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load beneficiary".encrypted()),
          data: []);
    } on Exception catch (_) {
      return MTBOtherAccountBeneficiaryResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load beneficiary".encrypted()),
          data: []);
    }
  }

  //ekPass ben
  @override
  Future<BeneficiaryFormDataResponse> getEkPassGetBeneficiaryFormData(
      GlobalRequestServiceType request) async {
    try {
      String url = "/IBMWBeneficiary/api/Beneficiary/GetBeneficiaryFormData";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return BeneficiaryFormDataResponse.fromJson(jsonDecode(response.body));
      }
      return BeneficiaryFormDataResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          benData: null);
    } on Exception catch (_) {
      return BeneficiaryFormDataResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          benData: null);
    }
  }

  @override
  Future<SaveOrDeleteBeneficiaryResponse> getSaveOrDeleteBeneficiary(
      SaveOrDeleteBeneficiaryRequest request, String benFor) async {
    //akbar
    try {
      String url = '';
      if (benFor == 'Save') {
        url = "/IBMWBeneficiary/api/Beneficiary/SaveBeneficiary";
      } else {
        //delete
        url = "/IBMWBeneficiary/api/Beneficiary/DeleteBeneficiary";
      }

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        SaveOrDeleteBeneficiaryResponse data =
            SaveOrDeleteBeneficiaryResponse.fromJson(jsonDecode(response.body));
        return data;
      }
      return SaveOrDeleteBeneficiaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    } on Exception catch (_) {
      return SaveOrDeleteBeneficiaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CardSummaryResponse?> getCardSummary(
      GlobalRequestServiceType request) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/GetCardSummary";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final responseMain =
            CardSummaryResponse.fromJson(jsonDecode(response.body));
        return responseMain;
      } else {
        final globalResponse = GlobalResponse(
            executionMessage: await 'Failed To Load Card'.decrypted(),
            isValid: false,
            statusCode: '',
            message: await 'Failed To Load Card'.decrypted());
        final responseReturn =
            CardSummaryResponse(globalResponse: globalResponse, data: null);
        return responseReturn;
      }
    } on Exception catch (_) {
      final globalResponse = GlobalResponse(
          executionMessage: await 'Failed To Load Card'.decrypted(),
          isValid: false,
          statusCode: '',
          message: await 'Failed To Load Card'.decrypted());
      final responseReturn =
          CardSummaryResponse(globalResponse: globalResponse, data: null);
      return responseReturn;
    }
  }

  @override
  Future<CreditCardDetailResponse?> getCardDetail(
      CardDetailRequest request) async {
    try {
      String url = "/IBMWCardService/cardService/GetCardDetailNewUI";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CreditCardDetailResponse.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<CardStatementResponse?> getCardStatement(
      CardStatementRequest request) async {
    try {
      String url = "/IBMWReport/api/statement/getstatement";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardStatementResponse.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<AccountHolderNameResponseDOM?> getAccountHolderName(
      AccountHolderNameRequestDOM requestDOM) async {
    try {
      String url = "/IBServices.svc/GetAccountStatus";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AccountHolderNameResponseDOM.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<CardEndorsementResponse?> getCardEndorsment(
      CardEndorsementRequest requestDOM) async {
    try {
      String url = "/IBMWCardService/cardService/GetCardEndorsmentDetail";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardEndorsementResponse.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<CardTapBalanceResponse?> getCardTapBalance(
      CardTapBalanceRequest requestDOM) async {
    try {
      String url = "/IBServices.svc/GetAvailableBalance";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardTapBalanceResponse.fromJson(jsonDecode(response.body));
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<AccountHolderNameServiceResponseDOM> getAccountHolderNameIBMW(
      AccountHolderNameNewRequestDOM requestDOM) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/GetAccountDetail";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AccountHolderNameServiceResponseDOM.fromJson(
            jsonDecode(response.body));
      }
      return AccountHolderNameServiceResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await 'Error Occured'.encrypted()));
    } on Exception catch (_) {
      return AccountHolderNameServiceResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await 'Error Occured'.encrypted()));
    }
  }

  @override
  Future<CardHolderNameNewResponsetDOM> getCardHolderNameIBMW(
      CardHolderNameNewRequestDOM requestDOM) async {
    try {
      String url = "/IBMWCardService/cardService/CreditCardValidation";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardHolderNameNewResponsetDOM.fromJson(
            jsonDecode(response.body));
      }
      return CardHolderNameNewResponsetDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await 'Error Occured'.encrypted()));
    } on Exception catch (_) {
      return CardHolderNameNewResponsetDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await 'Error Occured'.encrypted()));
    }
  }

  @override
  Future<FundTransferResponse> getFundTransferResponse(
      FundTransferRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/fundTransfer'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log(response.headers.toString());
      log(response.request.toString());
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final FundTransferResponse result =
            FundTransferResponse.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return FundTransferResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return FundTransferResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<Tuple2<List<MFSData>, String>> getMfsListReqResponse(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/GetMfsList'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        GetMfsListResponse data =
            GetMfsListResponse.fromJson(jsonDecode(response.body));
        if (data.data != null && data.data!.isNotEmpty) {
          return Tuple2(data.data!, '');
        } else {
          return Tuple2([],
              await data.globalResponse!.executionMessage!.decrypted() ?? '');
        }
      }
      return const Tuple2([], 'Error Occurred');
    } on Exception catch (_) {
      return const Tuple2([], 'Error Occurred');
    }
  }

  @override
  Future<DepositLinkAccountResponseModel> getDepositLinkAccountDetails(
      DepositLinkAccountRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/loadLinkAccount'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final DepositLinkAccountResponseModel result =
            DepositLinkAccountResponseModel.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return DepositLinkAccountResponseModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return DepositLinkAccountResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<DepositAccountProductInfoV2Response> getAccountProductInfoV2Details(
      DepositAccountProductInfoRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/loadAccountProductInfoV2'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final DepositAccountProductInfoV2Response result =
            DepositAccountProductInfoV2Response.fromJson(
                jsonDecode(response.body));
        return result;
      } else {
        return DepositAccountProductInfoV2Response(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return DepositAccountProductInfoV2Response(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CustomerAndNomineeInfoResponseModel> getCustomerNomineeInfoDetails(
      CustomerAndNomineeInfoRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/getCustomerAndNomineeInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final CustomerAndNomineeInfoResponseModel result =
            CustomerAndNomineeInfoResponseModel.fromJson(
                jsonDecode(response.body));
        return result;
      } else {
        return CustomerAndNomineeInfoResponseModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CustomerAndNomineeInfoResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CreateAccountProductResponseModel> getCreateAccountProductInfo(
      DepositCreationRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/createAccountProduct'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final CreateAccountProductResponseModel result =
            CreateAccountProductResponseModel.fromJson(
                jsonDecode(response.body));
        return result;
      } else {
        return CreateAccountProductResponseModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CreateAccountProductResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CreateAdviseResponseModel> getCreateAdvicetInfo(
      CreateAdviceRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/createAdvise'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final CreateAdviseResponseModel result =
            CreateAdviseResponseModel.fromJson(jsonDecode(response.body));
        return result;
      } else {
        return CreateAdviseResponseModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CreateAdviseResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<AccountProductBankingReqponseModel> getLoadAccountProductBanking(
      AccountProductBankingRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/loadAccountProductBanking'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final AccountProductBankingReqponseModel result =
            AccountProductBankingReqponseModel.fromJson(
                jsonDecode(response.body));
        return result;
      } else {
        return AccountProductBankingReqponseModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AccountProductBankingReqponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<ProductResponse> getOBAllProducts(ProductRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetOBAllProductsDetails'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ProductResponse.fromJson(jsonDecode(response.body));
      } else {
        return ProductResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load product information"),
            data: null);
      }
    } on Exception catch (_) {
      return ProductResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: "Failed to load product information"),
          data: null);
    }
  }

  @override
  Future<CardRewardRes> getCardReward(CardRewardReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/cardService/GetCardRewardPoints'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardRewardRes.fromJson(jsonDecode(response.body));
      } else {
        return CardRewardRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CardRewardRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<LastSixMonthTransactionResponse> getLastSixMonthTransactionData(
      CommonGlobalRequest request) async {
    try {
      String url = "/IBMWReport/api/Graph/GetMonthlyTrxGraph";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log(response.headers.toString());
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        LastSixMonthTransactionResponse data =
            LastSixMonthTransactionResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          var globalResponse = GlobalResponse(
              isValid: false,
              executionMessage: await data.globalResponse!.executionMessage
                  .toString()
                  .decrypted());

          return LastSixMonthTransactionResponse(
              globalResponse: globalResponse, data: data.data);
        }
      }
      return LastSixMonthTransactionResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    } on Exception catch (_) {
      return LastSixMonthTransactionResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<MonthlyTransactionDetalisResponseDOM> getMonthlyTransactionDetails(
      MonthlyTransactionDetalisRequestDOM request) async {
    try {
      String url = "/IBMWReport/api/Graph/GetCategorizeTrxGraph";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log(response.headers.toString());
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        MonthlyTransactionDetalisResponseDOM data =
            MonthlyTransactionDetalisResponseDOM.fromJson(
                jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          var globalResponse = GlobalResponse(
              isValid: false,
              executionMessage: await data.globalResponse!.executionMessage
                  .toString()
                  .decrypted());

          return MonthlyTransactionDetalisResponseDOM(
              globalResponse: globalResponse, data: data.data);
        }
      }
      return MonthlyTransactionDetalisResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    } on Exception catch (_) {
      return MonthlyTransactionDetalisResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<ProfessionResponse> getProfessionList(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Lookup/GetOBProfession'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ProfessionResponse.fromJson(jsonDecode(response.body));
      } else {
        return ProfessionResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return ProfessionResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<EligibleFdrDpsAccountResponseDOM> getEligibleFdrDpsAccountList(
      SourceAccountReq request) async {
    try {
      String url = "/IBMWAcctService/api/Loan/GetLoanEligibleAccounts";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        EligibleFdrDpsAccountResponseDOM data =
            EligibleFdrDpsAccountResponseDOM.fromJson(
                jsonDecode(response.body));
        if (data.data != null && data.data!.isNotEmpty) {
          return data;
        } else {
          var globalResponse = GlobalResponse(
              isValid: false,
              executionMessage: await data.globalResponse!.executionMessage
                  .toString()
                  .decrypted());

          return EligibleFdrDpsAccountResponseDOM(
              globalResponse: globalResponse, data: data.data);
        }
      }
      return EligibleFdrDpsAccountResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    } on Exception catch (_) {
      return EligibleFdrDpsAccountResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<CardSummaryByStatusResponseModel> getCardSummaryByStatusList(
      //test
      CardSummaryByStatusRequestModel request) async {
    try {
      String url = "/IBMWCardService/cardService/GetCardSummaryByStatus";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CardSummaryByStatusResponseModel data =
            CardSummaryByStatusResponseModel.fromJson(
                jsonDecode(response.body));
        return data;
      }
      return CardSummaryByStatusResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    } on Exception catch (_) {
      return CardSummaryByStatusResponseModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getCardStatusChangeResponse(
      CardStatusChangeRequestModel request) async {
    //CommonGlobalResponse
    try {
      String url = "/IBMWCardService/cardService/ChangeCardStatus";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to change the card status".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to change the card status".encrypted()));
    }
  }

  @override
  Future<LoanProductInfoResponseDOM> getLoanProductInfo(
      SourceAccountReq request) async {
    try {
      String url = "/IBMWAcctService/api/Loan/GetLoanProductInfo";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        LoanProductInfoResponseDOM data =
            LoanProductInfoResponseDOM.fromJson(jsonDecode(response.body));
        if (data.data != null && data.data!.isNotEmpty) {
          return data;
        } else {
          var globalResponse = GlobalResponse(
              isValid: false,
              executionMessage: await data.globalResponse!.executionMessage
                  .toString()
                  .decrypted());

          return LoanProductInfoResponseDOM(
              globalResponse: globalResponse, data: data.data);
        }
      }
      return LoanProductInfoResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    } on Exception catch (_) {
      return LoanProductInfoResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<AgentLoginResponse> getAgentLogin(AgentLoginRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/AgentLogin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AgentLoginResponse.fromJson(jsonDecode(response.body));
      } else {
        return AgentLoginResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load Information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AgentLoginResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load Information".encrypted()),
          data: null);
    }
  }

  @override
  Future<AgentLoginResponse> getAgentDeviceAdd(
      AgentDeviceAddRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/Onboard/AgentDeviceAdd'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AgentLoginResponse.fromJson(jsonDecode(response.body));
      } else {
        return AgentLoginResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load Information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AgentLoginResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load Information".encrypted()),
          data: null);
    }
  }

  @override
  Future<AppLoginRes> getApplicationLogin(
      AppLoginReq request, String encryptedToken) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Login/${encryptedToken.isEmpty ? 'GetActivationCode' : 'LoginWithActivation'}'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return AppLoginRes.fromJson(decryptedJson);
      } else {
        return AppLoginRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AppLoginRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<AppLoginRes> getApplicationBiometricLogin(
      BiometricLoginRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Login/BioMetricLogin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return AppLoginRes.fromJson(decryptedJson);
      } else {
        return AppLoginRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Biomeric login failed".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AppLoginRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Biomeric login failed".encrypted()),
          data: null);
    }
  }

  @override
  Future<AppLoginRes> getApplicationDeviceAdd(AppDeviceAddReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Login/ActivateDevice'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return AppLoginRes.fromJson(decryptedJson);
      } else {
        return AppLoginRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AppLoginRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<LoanFdrDpsResponseDOM> getCreateLoanFdrDpsResponse(
      LoanRequestDOM requestDOM) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Loan/CreateLoanRequest'),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('Header : $response.headers');
      log('Request : ${response.request}');
      log('Request JSON : ${json.encode(requestDOM.toJson())}');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        LoanFdrDpsResponseDOM data =
            LoanFdrDpsResponseDOM.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return LoanFdrDpsResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return LoanFdrDpsResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed execute loan reguest"),
            data: null);
      }
    } on Exception catch (_) {
      return LoanFdrDpsResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed execute loan reguest"),
          data: null);
    }
  }

  @override
  Future<OfferCategoryListResponse> getCardOfferCategoryList(
      GlobalRequestInnerModel requestInnerModel) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWGuest/api/offers/OfferSummary'),
        headers: await getReqHeader,
        body: json.encode(requestInnerModel.toJson()),
      );

      log('Header : $response.headers');
      log('Request : ${response.request}');
      log('Request JSON : ${json.encode(requestInnerModel.toJson())}');
      log('');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        OfferCategoryListResponse data =
            OfferCategoryListResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return OfferCategoryListResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return OfferCategoryListResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return OfferCategoryListResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<CardOfferMerchantListResponseDom> getCardOfferMerchantList(
      CardOfferMerchantListRequestDom requestDom) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWGuest/api/offers/OfferSummary'),
        headers: await getReqHeader,
        body: json.encode(requestDom.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(requestDom.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CardOfferMerchantListResponseDom data =
            CardOfferMerchantListResponseDom.fromJson(
                jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return CardOfferMerchantListResponseDom(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return CardOfferMerchantListResponseDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return CardOfferMerchantListResponseDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<FundTxnHistory> getFundTxnHistory(
      CommonGlobalRequest requestDOM) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/OBTxn/ObTxnHistory'),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        FundTxnHistory data =
            FundTxnHistory.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return FundTxnHistory(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: []);
        }
      } else {
        return FundTxnHistory(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed execute loan reguest"),
            data: []);
      }
    } on Exception catch (_) {
      return FundTxnHistory(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed execute loan reguest"),
          data: []);
    }
  }

  @override
  Future<FundTxnAccountInfo> getFundTxnAccountInfo(
      CommonGlobalRequest requestDOM) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/OBTxn/ObAccountInfo'),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(requestDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        FundTxnAccountInfo data =
            FundTxnAccountInfo.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return FundTxnAccountInfo(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage: data.globalResponse!.executionMessage!),
              data: null);
        }
      } else {
        return FundTxnAccountInfo(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed execute loan reguest".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return FundTxnAccountInfo(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed execute loan reguest".encrypted()),
          data: null);
    }
  }

  @override
  Future<FundTxnDisburseRes> getFundTxnDisburse(
      FundTxnDisburseReq requestDOM) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMW_CUST_ONBOARD/api/OBTxn/ObLoanDisbursed'),
        headers: await getReqHeader,
        body: json.encode(requestDOM.toJson()),
      );

      log('Header : $response.headers');
      log('Request : ${response.request}');
      log('Request JSON : ${json.encode(requestDOM.toJson())}');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        FundTxnDisburseRes data =
            FundTxnDisburseRes.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return FundTxnDisburseRes(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage: data.globalResponse!.executionMessage!),
              data: null);
        }
      } else {
        return FundTxnDisburseRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed execute loan reguest".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return FundTxnDisburseRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed execute loan reguest".encrypted()),
          data: null);
    }
  }

  @override
  Future<DistrictResponseDOM> getOtherBankDistrictList(
      DistrictRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/GetDistricts'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('Header ${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        DistrictResponseDOM responseDOM =
            DistrictResponseDOM.fromJson(jsonDecode(response.body));
        if (responseDOM.globalResponse!.isValid! && responseDOM.data != null) {
          return responseDOM;
        } else {
          return DistrictResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: responseDOM.globalResponse!.isValid,
                  executionMessage: await responseDOM
                      .globalResponse!.executionMessage!
                      .decrypted()),
              data: responseDOM.data);
        }
      } else {
        return DistrictResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'District list not found'),
            data: null);
      }
    } on Exception catch (_) {
      return DistrictResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'District list not found'),
          data: null);
    }
  }

  @override
  Future<BankResponseDOM> getOtherBanktList(DistrictRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/GetBanks'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('Header ${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        BankResponseDOM responseDOM =
            BankResponseDOM.fromJson(jsonDecode(response.body));
        if (responseDOM.globalResponse!.isValid! && responseDOM.data != null) {
          return responseDOM;
        } else {
          return BankResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: responseDOM.globalResponse!.isValid,
                  executionMessage: await responseDOM
                      .globalResponse!.executionMessage!
                      .decrypted()),
              data: responseDOM.data);
        }
      } else {
        return BankResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'Bank list not found'),
            data: null);
      }
    } on Exception catch (_) {
      return BankResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'Bank list not found'),
          data: null);
    }
  }

  @override
  Future<BranchResponseDOM> getOtherBankBranchList(
      BranchRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/GetBranches'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('Header ${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        BranchResponseDOM responseDOM =
            BranchResponseDOM.fromJson(jsonDecode(response.body));
        if (responseDOM.globalResponse!.isValid! && responseDOM.data != null) {
          return responseDOM;
        } else {
          return BranchResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: responseDOM.globalResponse!.isValid,
                  executionMessage: await responseDOM
                      .globalResponse!.executionMessage!
                      .decrypted()),
              data: responseDOM.data);
        }
      } else {
        return BranchResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'Branch list not found'),
            data: null);
      }
    } on Exception catch (_) {
      return BranchResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'Branch list not found'),
          data: null);
    }
  }

  @override
  Future<TransferTypeResponseDOM> getTransferTypeList(
      TransferTypeRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/GetFundTransferServices'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('Header ${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        TransferTypeResponseDOM responseDOM =
            TransferTypeResponseDOM.fromJson(jsonDecode(response.body));
        if (responseDOM.globalResponse!.isValid! && responseDOM.data != null) {
          return responseDOM;
        } else {
          return TransferTypeResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: responseDOM.globalResponse!.isValid,
                  executionMessage: await responseDOM
                      .globalResponse!.executionMessage!
                      .decrypted()),
              data: responseDOM.data);
        }
      } else {
        return TransferTypeResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'Transfer type not found'),
            data: null);
      }
    } on Exception catch (_) {
      return TransferTypeResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'Transfer type not found'),
          data: null);
    }
  }

  @override
  Future<AvailableCardResp> getAvailableCards(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/cardService/GetAvailableCards'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AvailableCardResp.fromJson(jsonDecode(response.body));
      } else {
        return AvailableCardResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed execute loan reguest"),
            data: []);
      }
    } on Exception catch (_) {
      return AvailableCardResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed execute loan reguest"),
          data: []);
    }
  }

  @override
  Future<OtherBankTransferResponseDOM> getOtherBankTransferResponse(
      OtherBankTransferRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/fundTransfer'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        OtherBankTransferResponseDOM responseDOM =
            OtherBankTransferResponseDOM.fromJson(jsonDecode(response.body));
        if (responseDOM.globalResponse!.isValid!) {
          return responseDOM;
        } else {
          return OtherBankTransferResponseDOM(
              globalResponse: GlobalResponse(
                  isValid: responseDOM.globalResponse!.isValid,
                  executionMessage: await responseDOM
                      .globalResponse!.executionMessage!
                      .decrypted()),
              data: responseDOM.data);
        }
      } else {
        return OtherBankTransferResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Fund Transfer Failed"),
            data: null);
      }
    } on Exception catch (_) {
      return OtherBankTransferResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Fund Transfer Failed"),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> addSelfCard(AddSelfCardReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/cardService/AddSelfCard'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed execute loan reguest"),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed execute loan reguest"),
          data: null);
    }
  }

  @override
  Future<GetBillResModel> getBillInformation(GetBillModel request) async {
    try {
      String url = "/IBMWPaybills/api/paybills/getbill";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return GetBillResModel.fromJson(jsonDecode(response.body));
      }
      return GetBillResModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    } on Exception catch (_) {
      return GetBillResModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to execute request".encrypted()),
          data: null);
    }
  }

  @override
  Future<HistoryResponseDOM> getTransferPaymentHistory(
      HistoryRequestDOM request) async {
    try {
      String url = "/IBMWTXN/api/transaction/FundTransferHistory";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return HistoryResponseDOM.fromJson(jsonDecode(response.body));
      } else {
        return HistoryResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Failed to load history".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return HistoryResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load history".encrypted()),
          data: null);
    }
  }

  @override
  Future<EcommerceSelectedAccountResponseDOM> getEcommerceEnableAcc(
      GlobalRequestInnerModel request) async {
    try {
      String url = "/IBMWAcctService/api/Settings/GetUserEcomAccounts";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return EcommerceSelectedAccountResponseDOM.fromJson(
            jsonDecode(response.body));
      } else {
        return EcommerceSelectedAccountResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return EcommerceSelectedAccountResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getEcommerceAccUpdate(
      EcommerceAccountUpdateReqDOM reqDOM) async {
    try {
      String url = "/IBMWAcctService/api/Settings/AddRemoveUserEcomAccount";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(reqDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(reqDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final responseJson =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: responseJson.globalResponse!.isValid,
                executionMessage: await responseJson
                        .globalResponse!.executionMessage
                        ?.decrypted() ??
                    ''),
            data: responseJson.data);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to update"),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to update"),
          data: null);
    }
  }

  @override
  Future<AccountDetailsResDOM> getAccountDetails(
      AccountDetailsReqDOM reqDOM) async {
    try {
      String url = "/IBMWAcctService/api/v1/accountService/AccountInfo_Detail";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(reqDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(reqDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        var serviceResponse =
            AccountDetailsResDOM.fromJson(jsonDecode(response.body));

        if (serviceResponse.globalResponse!.isValid! &&
            serviceResponse.data != null &&
            serviceResponse.data!.accountInfoDetailKeyValue != null) {
          return serviceResponse;
        } else {
          serviceResponse.globalResponse!.executionMessage =
              await serviceResponse.globalResponse!.executionMessage!
                  .decrypted();
          return serviceResponse;
        }
      } else {
        return AccountDetailsResDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return AccountDetailsResDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<DownloadReceiptResDOM> getReceiptDownload(
      DownloadReceiptReqDOM reqDOM) async {
    try {
      String url = "/IBMWReport/api/download/getdownload";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(reqDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(reqDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return DownloadReceiptResDOM.fromJson(jsonDecode(response.body));
      } else {
        return DownloadReceiptResDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return DownloadReceiptResDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<AccountTransactionResDOM> getAccountTransaction(
      AccountTransactionReqDOM reqDOM) async {
    try {
      String url = "/IBMWReport/api/statement/getstatement";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(reqDOM.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(reqDOM.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        var tranxResponse =
            AccountTransactionResDOM.fromJson(jsonDecode(response.body));

        if (tranxResponse.globalResponse!.isValid! &&
            tranxResponse.data != null) {
          return tranxResponse;
        } else {
          tranxResponse.globalResponse!.executionMessage =
              await tranxResponse.globalResponse!.executionMessage!.decrypted();
          return tranxResponse;
        }
      } else {
        return AccountTransactionResDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return AccountTransactionResDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> checkAuthSession(
      CommonGlobalRequest request) async {
    try {
      String url = "/IBMWAcctService/api/Login/CheckSession";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, statusCode: "dLpDyufbdour3xJyb5rl4Q=="));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, statusCode: "dLpDyufbdour3xJyb5rl4Q=="));
    }
  }

  @override
  Future<CommonGlobalResponse> changePassword(ChangePasswordReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMW_CUST_ONBOARD/api/Onboard/ChangeAgentPassword'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<PasswordResetVerificationResDOM> forgetPasswordVerify(
      PasswordResetVerificationReqDOM request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/ValidatePasswordResetRequest'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final mainResponse =
            PasswordResetVerificationResDOM.fromJson(jsonDecode(response.body));
        if (mainResponse.globalResponse!.isValid! &&
            mainResponse.data != null) {
          return mainResponse;
        } else {
          mainResponse.globalResponse = GlobalResponse(
              isValid: mainResponse.globalResponse!.isValid,
              executionMessage: await mainResponse
                  .globalResponse!.executionMessage!
                  .decrypted());
          return mainResponse;
        }
      } else {
        return PasswordResetVerificationResDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to verify"),
            data: null);
      }
    } on Exception catch (_) {
      return PasswordResetVerificationResDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to verify"),
          data: null);
    }
  }

  @override
  Future<PasswordSmsEmailVerifyResDom> verifySmsEmailOtp(
      PasswordSmsEmailVerifyReqDom request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/ValidatePasswordResetVerificationCode'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final mainResponse =
            PasswordSmsEmailVerifyResDom.fromJson(jsonDecode(response.body));
        mainResponse.globalResponse = GlobalResponse(
            isValid: mainResponse.globalResponse!.isValid,
            executionMessage: await mainResponse
                .globalResponse!.executionMessage!
                .decrypted());
        return mainResponse;
      } else {
        return PasswordSmsEmailVerifyResDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to verify"),
            data: null);
      }
    } on Exception catch (_) {
      return PasswordSmsEmailVerifyResDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to verify"),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> passwordResetRequest(
      PasswordResetFinalRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/VerifyPasswordResetRequest'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final mainResponse =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        mainResponse.globalResponse = GlobalResponse(
            isValid: mainResponse.globalResponse!.isValid,
            executionMessage: await mainResponse
                .globalResponse!.executionMessage!
                .decrypted());
        return mainResponse;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'Failed to reset'),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'Failed to reset'),
          data: null);
    }
  }

  @override
  Future<PasswordSmsEmailVerifyResDom> resendSmsEmailOtp(
      ResendSmsEmailOTPReqDOM request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/SendPasswordResetVerificationCode'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final mainResponse =
            PasswordSmsEmailVerifyResDom.fromJson(jsonDecode(response.body));
        mainResponse.globalResponse = GlobalResponse(
            isValid: mainResponse.globalResponse!.isValid,
            executionMessage: await mainResponse
                .globalResponse!.executionMessage!
                .decrypted());
        return mainResponse;
      } else {
        return PasswordSmsEmailVerifyResDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: 'Failed to resend'),
            data: null);
      }
    } on Exception catch (_) {
      return PasswordSmsEmailVerifyResDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: 'Failed to resend'),
          data: null);
    }
  }

  @override
  Future<SwitchProfileModeRes> switchProfileMode(
      SwitchProfileModeReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Settings/ChangeModeOfOperation'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return SwitchProfileModeRes.fromJson(jsonDecode(response.body));
      } else {
        return SwitchProfileModeRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return SwitchProfileModeRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<FetchUserEmail> fetchUserEmail(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/CheckUserEmail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        FetchUserEmail data =
            FetchUserEmail.fromJson(jsonDecode(response.body));
        if (data.data != null) {
          data.data!.email = await data.data!.email!.decrypted();
        }
        data.globalResponse!.executionMessage =
            await data.globalResponse!.executionMessage!.decrypted();
        return data;
      } else {
        return FetchUserEmail(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return FetchUserEmail(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<EmailVerificationCodeRes> sendEmailVerificationCode(
      EmailVerificationCodeReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Settings/SendEmailVerificationCode'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return EmailVerificationCodeRes.fromJson(jsonDecode(response.body));
      } else {
        return EmailVerificationCodeRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return EmailVerificationCodeRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<AddUserEmailRes> addUserEmail(AddUserEmailReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/AddUserEmail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return AddUserEmailRes.fromJson(jsonDecode(response.body));
      } else {
        return AddUserEmailRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return AddUserEmailRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<CreditCardDetailsResDom> getCardDetailsBillPay(
      CreditCardDetailsReqDom request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWCardService/cardService/GetCreditCardAccountDetail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CreditCardDetailsResDom.fromJson(jsonDecode(response.body));
      } else {
        return CreditCardDetailsResDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CreditCardDetailsResDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<UsdCurrencyRateResDom> getUsdRate(
      UsdCurrencyRateReqDom request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBServices.svc/CreditCard_FetchEquivalentBDTAmountOfUSD'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return UsdCurrencyRateResDom.fromJson(jsonDecode(response.body));
      } else {
        return UsdCurrencyRateResDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return UsdCurrencyRateResDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<OwnTransferResponseDOM> getCardBillPaymentResponse(
      CardBillPaymentRequestDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/CardService/CardPayment'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return OwnTransferResponseDOM.fromJson(jsonDecode(response.body));
      } else {
        return OwnTransferResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Payment Failed".encrypted()));
      }
    } on Exception catch (_) {
      return OwnTransferResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Payment Failed".encrypted()));
    }
  }

  @override
  Future<CreditCardBeneficiaryResponseDom> getCreditCardBeneficiryListResponse(
      GlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBServices.svc/CreditCard_GetAllBeneficiaryList'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CreditCardBeneficiaryResponseDom.fromJson(
            jsonDecode(response.body));
      } else {
        return CreditCardBeneficiaryResponseDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load beneficiary".encrypted()));
      }
    } on Exception catch (_) {
      return CreditCardBeneficiaryResponseDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load beneficiary".encrypted()));
    }
  }

  @override
  Future<TransactionListResponseDom> getTransactionTypeListResponse(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/GetTransactionProfiles'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return TransactionListResponseDom.fromJson(jsonDecode(response.body));
      } else {
        return TransactionListResponseDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load transactoin list".encrypted()));
      }
    } on Exception catch (_) {
      return TransactionListResponseDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load transactoin list".encrypted()));
    }
  }

  @override
  Future<TransactionLimitDetailsResDom> getTransactionLimitDetailsResponse(
      TransactionLimitDetailsReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWTXN/api/transaction/GetTransactionLimit'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return TransactionLimitDetailsResDom.fromJson(
            jsonDecode(response.body));
      } else {
        return TransactionLimitDetailsResDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load transactoin details".encrypted()));
      }
    } on Exception catch (_) {
      return TransactionLimitDetailsResDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load transactoin details".encrypted()));
    }
  }

  @override
  Future<CommonGlobalResponse> getChangePasswordResponse(
      PasswordChangeReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Password/ChangeUserPassword'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to change password".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to change password".encrypted()));
    }
  }

  @override
  Future<ModuleConfigurationResDom> getModuleConfiguration(
      ModuleConfigurationReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/GetConfiguration'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ModuleConfigurationResDom.fromJson(jsonDecode(response.body));
      } else {
        return ModuleConfigurationResDom(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load configuration data".encrypted()));
      }
    } on Exception catch (_) {
      return ModuleConfigurationResDom(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load configuration data".encrypted()));
    }
  }

  @override
  Future<MicroContentResp> getMicrositeURL(
      GlobalRequestServiceType request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWPAYBILLS/api/paybills/getbill'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return MicroContentResp.fromJson(
            await AppHelper.decryptDataObject(jsonDecode(response.body)));
      } else {
        return MicroContentResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return MicroContentResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<ChequeLeafResponse> geAccountChequeLeafList(
      GlobalRequestInnerModel request) async {
    try {
      String url = "/IBMWAcctService/api/chequeService/GetChequeLeaf";

      Response response = await post(
        Uri.parse(endpoint + url),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ChequeLeafResponse.fromJson(jsonDecode(response.body));
      } else {
        return ChequeLeafResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return ChequeLeafResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> doChequeBookRequest(
      ChequeBookRrquest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/chequeService/DoChequeBookRequest'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<ChequeBookSummaryResponse> getChequeBookRequestSummaryResponse(
      ChequeBookSummaryRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/chequeService/GetChequeBookRequestSummary'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ChequeBookSummaryResponse.fromJson(jsonDecode(response.body));
      } else {
        return ChequeBookSummaryResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed To Load Cheque Book".encrypted()));
      }
    } on Exception catch (_) {
      return ChequeBookSummaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed To Load Cheque Book".encrypted()));
    }
  }

  @override
  Future<LastTopupResponse> gelastTopupInfoList(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        //
        Uri.parse('$endpoint/IBMWAcctService/api/v1/utility/lasttopupinfo'),
        //Uri.parse('$endpoint/ibmw/api/v1/utility/lasttopupinfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );
      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        LastTopupResponse data =
            LastTopupResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return LastTopupResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return LastTopupResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return LastTopupResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<TopupBundleResponse> getRechargeBundleResponse(
      TopupBundleRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/utility/topupbundle'), //old url
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        TopupBundleResponse data =
            TopupBundleResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return TopupBundleResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return TopupBundleResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return TopupBundleResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }
  //IBServices.svc/CheckTransactionLimit

  @override
  Future<MicrositeRedirectResp> getMicrositeRedirect(
      MicrositeRedirectReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWPAYBILLS/api/paybills/getbill'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return MicrositeRedirectResp.fromJson(jsonDecode(response.body));
      } else {
        return MicrositeRedirectResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return MicrositeRedirectResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<CommonGlobalResponse> getCardPINServiceResponse(
      CardPinResetChangeReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/cardService/CardPinChangeReset'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "PIN Service Request Failed".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "PIN Service Request Failed".encrypted()));
    }
  }

  @override
  Future<OwnAccountSummeryResponse> getOwnAccountSummeryList(
      OwnAccountSummeryRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/GetOwnAccountSummary'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return OwnAccountSummeryResponse.fromJson(decryptedJson);
      } else {
        return OwnAccountSummeryResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load account list"));
      }
    } on Exception catch (_) {
      return OwnAccountSummeryResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load account list"));
    }
  }

  @override
  Future<CommonGlobalResponse> getBiometricEnabled(
      BiometricStatusChangeRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/EnableBiometric'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to update biometric status".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to update biometric status".encrypted()));
    }
  }

  @override
  Future<InwardOutwardChequeResponse> getInwardOutwardChequeList(
      InwardOutwardChequeRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/chequeService/ClearingChequeDetails'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return InwardOutwardChequeResponse.fromJson(jsonDecode(response.body));
      } else {
        return InwardOutwardChequeResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load cheque list".encrypted()));
      }
    } on Exception catch (_) {
      return InwardOutwardChequeResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load cheque list".encrypted()));
    }
  }

  @override
  Future<InwardOutwardChequeDetailsResponse> getInwardOutwardChequeImage(
      InwardOutwardChequeDetailsRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/chequeService/ClearingChequeImage'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return InwardOutwardChequeDetailsResponse.fromJson(
            jsonDecode(response.body));
      } else {
        return InwardOutwardChequeDetailsResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load cheque image".encrypted()));
      }
    } on Exception catch (_) {
      return InwardOutwardChequeDetailsResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load cheque image".encrypted()));
    }
  }

  @override
  Future<SanchayapatraSummaryResponse> getSanchayapatraSummaryList(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        //
        Uri.parse(
            '$endpoint/IBMWGuest/api/additional-service/GetSanchayapatraSummary'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );
      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        SanchayapatraSummaryResponse data =
            SanchayapatraSummaryResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return SanchayapatraSummaryResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return SanchayapatraSummaryResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return SanchayapatraSummaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<SanchayapatraDownloadResponse> getSanchayapatraDownloadResponseData(
      SanchayapatraDownloadRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWReport/api/download/getdownload'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        SanchayapatraDownloadResponse data =
            SanchayapatraDownloadResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return SanchayapatraDownloadResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return SanchayapatraDownloadResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return SanchayapatraDownloadResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<CashByCodeGenerateResponse> getCashByCodeGeneratedResponseData(
      CashByCodeGenerateRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWCardService/cardService/CashByCode'), //InPull_GetCashByCode∏
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CashByCodeGenerateResponse data =
            CashByCodeGenerateResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return CashByCodeGenerateResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage: await data.globalResponse!.executionMessage!
                      .decrypted()));
        }
      } else {
        return CashByCodeGenerateResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to generate code"));
      }
    } on Exception catch (_) {
      return CashByCodeGenerateResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to generate code"));
    }
  }

  @override
  Future<CommonGlobalResponse> getSignOut(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Login/SignOut'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return CommonGlobalResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<CardOfferResp> getSliderImages(CardOfferReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWGuest/api/offers/GetOfferPromos'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CardOfferResp data = CardOfferResp.fromJson(jsonDecode(response.body));
        if (data.globalResponse!.isValid!) {
          return data;
        } else {
          return CardOfferResp(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse!.executionMessage!.decrypted()),
              data: null);
        }
      } else {
        return CardOfferResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CardOfferResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<MicrositeHistoryResp> getMicrositeHistory(
      GlobalRequestWithClientID request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWPAYBILLS/api/paybills/getbills'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return MicrositeHistoryResp.fromJson(
            await AppHelper.decryptDataObject(jsonDecode(response.body)));
      } else {
        return MicrositeHistoryResp(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return MicrositeHistoryResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<MicrositeCancelResp> getMicrositeCancel(
      MicrositeCancelReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWPAYBILLS/api/paybills/cancelbill'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return MicrositeCancelResp.fromJson(jsonDecode(response.body));
      } else {
        return MicrositeCancelResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return MicrositeCancelResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<ChequeLeafListResponse> getChequeBookLeafListResponse(
      ChequeLeafListRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/chequeService/GetChequeBookLeafDetails'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        ChequeLeafListResponse data =
            ChequeLeafListResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return ChequeLeafListResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Failed to cheque leaf".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return ChequeLeafListResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to cheque leaf".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getStopChequeRequestResponse(
      StopChequeRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/chequeService/StopCheque'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Failed placed request".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed placed request".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getPositivePayResponse(
      PositivePayReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/chequeService/DoPositivePay'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Positive pay request placed".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Positive pay request failed".encrypted()),
          data: null);
    }
  }

  @override
  Future<CardLimitResponse> getCardCurrentLimitProfile(
      CardLimitRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWCardService/cardService/GetCardTransactionProfile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CardLimitResponse data =
            CardLimitResponse.fromJson(jsonDecode(response.body));
        data.globalResponse!.executionMessage =
            await data.globalResponse!.executionMessage!.decrypted();
        return data;
      } else {
        return CardLimitResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return CardLimitResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getCardCurrentLimitUpdate(
      CardLimitUpdateRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWCardService/cardService/ChangeCardTransactionLimit'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));

        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "Failed update limit data".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed update limit data".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonHistoryResp> getHistoryList(CommonHistoryReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWReport/api/History/TransactionHistory'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonHistoryResp data =
            CommonHistoryResp.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonHistoryResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonHistoryResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getAddAccountValidation(
      AddAccountValidationReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/SelfAddAccountValidation'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getAddAccount(AddAccountReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/v1/accountService/SelfAddAccount'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<ATMInfoResp?> loadAllATM(String type) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/LoadATMAllInfo_android'),
        headers: await getReqHeader,
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(response.body);

      if (response.statusCode == 200) {
        return ATMInfoResp.fromJson(jsonDecode(response.body));
      } else {
        return null;
      }
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<BranchInfoResp?> loadAllBranch(String type) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/LoadBranchAllInfo_android'),
        headers: await getReqHeader,
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(response.body);

      if (response.statusCode == 200) {
        return BranchInfoResp.fromJson(jsonDecode(response.body));
      } else {
        return null;
      }
    } on Exception catch (_) {
      return null;
    }
  }

  @override
  Future<CommonGlobalResponse> uploadProfileImage(
      ProfileImageUpdReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/UpdateUserProfile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CurrencyRateRes> getCurrencyRate(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/CurrencyConversionRate'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CurrencyRateRes data =
            CurrencyRateRes.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CurrencyRateRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CurrencyRateRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UserProfileResp> getUserProfileSetting(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/GetUserProfile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        UserProfileResp data =
            UserProfileResp.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return UserProfileResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UserProfileResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> updateEcommerceProfileSetting(
      UpdateUserProfileReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/EnableEcommerce'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        CommonGlobalResponse data =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        return data;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<VirtualCardTypeResp> getVirtualCardType(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/getCardType'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return VirtualCardTypeResp.fromJson(
            await AppHelper.decryptDataObject(jsonDecode(response.body)));
      } else {
        return VirtualCardTypeResp(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return VirtualCardTypeResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<CardPromotionResp> getCardPromotion(CardPromotionReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/getCardPromotion'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CardPromotionResp.fromJson(jsonDecode(response.body));
      } else {
        return CardPromotionResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CardPromotionResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<VirtualCardCustomerRes> getVirtualCustomerDetails(
      VirtualCardCustomerReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/getCustomerDetails'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return VirtualCardCustomerRes.fromJson(jsonDecode(response.body));
      } else {
        return VirtualCardCustomerRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return VirtualCardCustomerRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CreateVirtualCardResp> createVirtualCard(
      CreateVirtualCardReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/createVirtualCard'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CreateVirtualCardResp.fromJson(jsonDecode(response.body));
      } else {
        return CreateVirtualCardResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CreateVirtualCardResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<VirtualCardListResp> getVirtualCard(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/getVirtualCard'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return VirtualCardListResp.fromJson(jsonDecode(response.body));
      } else {
        return VirtualCardListResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return VirtualCardListResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<VirtualCardDetailResp> getVirtualCardDetail(
      VirtualCardDetailReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/ibmwcardservice/cardService/getVirtualCardDetails'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return VirtualCardDetailResp.fromJson(decryptedJson);
      } else {
        return VirtualCardDetailResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return VirtualCardDetailResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getVirtualCardPinUpdate(
      VirtualCardPinReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/virtualCardPinSetup'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UserProfileResult> getGetUserProfileResult(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/GetUserProfile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return ServiceHepler.getUserProfileResult(
            UserProfileResult.fromJson(jsonDecode(response.body)));
      } else {
        return UserProfileResult(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return UserProfileResult(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getActiveVirtualCard(
      VirtualCardActiveReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/activateVirtualCard'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return CommonGlobalResponse.fromJson(jsonDecode(response.body));
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  //this Api call take QR Payload as string and get respected QR DOM, by Arifur Rahaman on 28 Nov, 2024
  @override
  Future<QrPayloadParseResDom> getQrPayloadParseDom(
      QrPayloadParseReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWCardService/cardService/GetQrDetail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return QrPayloadParseResDom.fromJson(decryptedJson);
      } else {
        return QrPayloadParseResDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "QR Payment Parsing Failed"),
            data: null);
      }
    } on Exception catch (_) {
      return QrPayloadParseResDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "QR Payment Parsing Failed"),
          data: null);
    }
  }

  @override
  Future<QrEmiStatusResDOM> getQrMerchantEmiStatus(
      QrEmiStatusReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/cardService/GetMerchantEMIStatus'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return QrEmiStatusResDOM.fromJson(decryptedJson);
      } else {
        return QrEmiStatusResDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Merchant EMI Status Not Found "),
            data: null);
      }
    } on Exception catch (_) {
      return QrEmiStatusResDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: "Merchant EMI Status Not Found"),
          data: null);
    }
  }

  @override
  Future<OwnTransferResponseDOM> getQRPaymentResponse(
      QrPaymentFinalReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/ibmwcardservice/CardService/QRPayment'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return OwnTransferResponseDOM.fromJson(jsonDecode(response.body));
      } else {
        return OwnTransferResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "QR Payment Failed".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return OwnTransferResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "QR Payment Failed".encrypted()),
          data: null);
    }
  }

  @override
  Future<SendOTPRes> getQrMerchantOTP(QrEmiMerchantOtpReqDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/SendOtpEMIMarchent'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return SendOTPRes.fromJson(jsonDecode(response.body));
      } else {
        return SendOTPRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "QR Payment Merchant OTP Generatioin Failed"
                        .encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return SendOTPRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "QR Payment Merchant OTP Generatioin Failed"
                      .encrypted()),
          data: null);
    }
  }

  @override
  Future<AirportServiceRequestListResponseDom> getAirportRequestedList(
      GlobalRequestInnerModel request, AirportServiceType serviceType) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint${serviceType == AirportServiceType.airportPicknDrop ? '/IBMWGuest/api/additional-service/GeAirportPicknDropSummary' : '/IBMWGuest/api/additional-service/GetAirportMeetnGreetSummary'}'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return AirportServiceRequestListResponseDom.fromJson(decryptedJson);
      } else {
        return AirportServiceRequestListResponseDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "No Request Found"),
            data: null);
      }
    } on Exception catch (_) {
      return AirportServiceRequestListResponseDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "No Request Found"),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getAirportServiceRequestDOM(
      AirportRequestStopReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWGuest/api/additional-service/CancelAirportPicknDrop'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Cancel Request Failed"),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Cancel Request Failed"),
          data: null);
    }
  }

  @override
  Future<AirportServiceRequestDataDOM> getAirportServiceRequestData(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWGuest/api/additional-service/GetAirportPicknDropInfo'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return AirportServiceRequestDataDOM.fromJson(decryptedJson);
      } else {
        return AirportServiceRequestDataDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Request Failed"),
            data: null);
      }
    } on Exception catch (_) {
      return AirportServiceRequestDataDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Request Failed"),
          data: null);
    }
  }

  @override
  Future<MicroPaymentResp> getMicroSitePayment(MicroPaymentReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWPAYBILLS/api/paybills/payment'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return MicroPaymentResp.fromJson(jsonDecode(response.body));
      } else {
        return MicroPaymentResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return MicroPaymentResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<DynamicViewResp> getDynamicFormView(
      GlobalRequestServiceType request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/LoadFormModule'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return DynamicViewResp.fromJson(decryptedJson);
      } else {
        return DynamicViewResp(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return DynamicViewResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  //tax return
  @override
  Future<TaxReturnInfoResponse> getTaxInfoDetailsResponse(
      GlobalRequestInnerModel requestInnerModel) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWGuest/api/additional-service/GetTaxReturnInfo'),
        headers: await getReqHeader,
        body: json.encode(requestInnerModel.toJson()),
      );

      log('Header : $response.headers');
      log('Request : ${response.request}');
      log('Request JSON : ${json.encode(requestInnerModel.toJson())}');
      log('');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        TaxReturnInfoResponse data =
            TaxReturnInfoResponse.fromJson(jsonDecode(response.body));
        if (data.globalResponse.isValid!) {
          return data;
        } else {
          return TaxReturnInfoResponse(
              globalResponse: GlobalResponse(
                  isValid: false,
                  executionMessage:
                      await data.globalResponse.executionMessage!.decrypted()),
              taxInfoData: null);
        }
      } else {
        return TaxReturnInfoResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            taxInfoData: null);
      }
    } on Exception catch (_) {
      return TaxReturnInfoResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          taxInfoData: null);
    }
  }

  @override
  Future<TaxSummaryResponse> getTaxReturnSummaryResponse(
      GlobalRequestInnerModel requestInnerModel) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWGuest/api/additional-service/GetTaxReturnSummary'),
        headers: await getReqHeader,
        body: json.encode(requestInnerModel.toJson()),
      );

      log('Header : $response.headers');
      log('Request : ${response.request}');
      log('Request JSON : ${json.encode(requestInnerModel.toJson())}');
      log('');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return TaxSummaryResponse.fromJson(decryptedJson);
      } else {
        return TaxSummaryResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            data: null);
      }
    } on Exception catch (_) {
      return TaxSummaryResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          data: null);
    }
  }

  @override
  Future<TaxReturnAddResponseData> addTaxReturnRequest(
      TaxReturnAddRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWGuest/api/additional-service/AddTaxReturn'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return TaxReturnAddResponseData.fromJson(jsonDecode(response.body));
      } else {
        return TaxReturnAddResponseData(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            taxReturnSummaryData: null);
      }
    } on Exception catch (_) {
      return TaxReturnAddResponseData(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          taxReturnSummaryData: null);
    }
  }

  @override
  Future<BinimoyUserExistResp> getBinimoyCheckUserExist(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWBinimoy/api/IsExistsBinimoyUser'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return BinimoyUserExistResp.fromJson(jsonDecode(response.body));
      } else {
        return BinimoyUserExistResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return BinimoyUserExistResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<BinimoyDeviceRegResp> getBinimoyRegisterDevice(
      BinimoyDeviceRegReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/GetIDTPRequestTemplate'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyDeviceRegResp.fromJson(decryptedJson);
      } else {
        return BinimoyDeviceRegResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
        );
      }
    } on Exception catch (_) {
      return BinimoyDeviceRegResp(
        globalResponse: GlobalResponse(
            isValid: false, executionMessage: "Failed to load information"),
      );
    }
  }

  @override
  Future<AirportRequestResponseDom> getAirportServicePlaceRequest(
      AirportServiceRequestFinal request,
      AirportServiceType serviceType) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint${serviceType == AirportServiceType.airportPicknDrop ? '/IBMWGuest/api/additional-service/AddAirportPicknDrop' : '/IBMWGuest/api/additional-service/AddAirportMeetnGreet'}'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return AirportRequestResponseDom.fromJson(decryptedJson);
      } else {
        return AirportRequestResponseDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Request Failed"),
            data: null);
      }
    } on Exception catch (_) {
      return AirportRequestResponseDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Request Failed"),
          data: null);
    }
  }

  @override
  Future<BannerModelResp> getLoginBanner(CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWGuest/api/utility/Homepage'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        return BannerModelResp.fromJson(jsonDecode(response.body));
      } else {
        return BannerModelResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return BannerModelResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<UserIdRecoveryMobileResponseDOM> getVerifyMobileNoUserId(
      UserIdRecoveryMobileRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/UserIdRecoveryRequest'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return UserIdRecoveryMobileResponseDOM.fromJson(decryptedJson);
      } else {
        return UserIdRecoveryMobileResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to verify mobile number"),
            data: null);
      }
    } on Exception catch (_) {
      return UserIdRecoveryMobileResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: "Failed to verify mobile number"),
          data: null);
    }
  }

  @override
  Future<UserIdRecoveryFinalResponseDOM> getRecoverUserIdResponse(
      UserIdRecoveryFinalRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWAcctService/api/Password/VerifyUserIdRecoveryRequest'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return UserIdRecoveryFinalResponseDOM.fromJson(decryptedJson);
      } else {
        return UserIdRecoveryFinalResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to recover user id"),
            data: null);
      }
    } on Exception catch (_) {
      return UserIdRecoveryFinalResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to recover user id"),
          data: null);
    }
  }

  //simple registration
  @override
  Future<RegistrationMobileVerificationResponse> getValidateUserMobileResponse(
      RegistrationMobileVerificationRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/validateUserMobile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return RegistrationMobileVerificationResponse.fromJson(decryptedJson);
      } else {
        return RegistrationMobileVerificationResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load information"),
            verificationData: null);
      }
    } on Exception catch (_) {
      return RegistrationMobileVerificationResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"),
          verificationData: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getSelfRegVerifyMobileResponse(
      SelfRegVerifyMobileRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/selfRegVerifyMobile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<SelfRegAccountSummaryResponse> getSelfRegAccountSummaryListResponse(
      SelfRegAccountSummaryRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/selfRegAccountSummary'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return SelfRegAccountSummaryResponse.fromJson(decryptedJson);
      } else {
        return SelfRegAccountSummaryResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return SelfRegAccountSummaryResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "Failed to load information".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getValidateUserNameResponse(
      ValidateUserNameRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/validateUsername'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<CommonGlobalResponse> getRegistrationByMobileResponse(
      RegistrationByMobileRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/registrationByMobile'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<DeviceRegistrationResp> getBinimoyDeviceRegistration(
      DeviceRegistrationReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBSERVICES.SVC/IDTP_DeviceRegistration'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));

        return DeviceRegistrationResp.fromJson(decryptedJson);
      } else {
        return DeviceRegistrationResp(
            isValid: false, executionMessage: "Failed to load information");
      }
    } on Exception catch (_) {
      return DeviceRegistrationResp(
          isValid: false, executionMessage: "Failed to load information");
    }
  }

  @override
  Future<BinimoyTransHistoryResp> getBinimoyTranHistory(
      BinimoyTransHistoryReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBSERVICES.SVC/GetTransactionHistory'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyTransHistoryResp.fromJson(decryptedJson);
      } else {
        return BinimoyTransHistoryResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return BinimoyTransHistoryResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<BinimoyAccountDetaiResp> getBinimoyAccountDetail(
      GlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWBinimoy/api/GetBinimoyCustomerDetail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyAccountDetaiResp.fromJson(decryptedJson);
      } else {
        return BinimoyAccountDetaiResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return BinimoyAccountDetaiResp(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<AddExitingIDTPRespModel> addBinimoyExistingUser(
      AddExitingBinimoyReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWBinimoy/api/AddBinimoyUser'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return AddExitingIDTPRespModel.fromJson(decryptedJson);
      } else {
        return AddExitingIDTPRespModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage:
                    await "Failed to load information".encrypted()));
      }
    } on Exception catch (_) {
      return AddExitingIDTPRespModel(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage:
                  await "Failed to load information".encrypted()));
    }
  }

  @override
  Future<GlobalResponse> checkBinimoyValidMFS(CheckValidMFSReq request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWBeneficiary/api/Beneficiary/validateBeneficiary'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return GlobalResponse.fromJson(decryptedJson);
      } else {
        return GlobalResponse(
            isValid: false,
            executionMessage: await "Failed to load information".encrypted());
      }
    } on Exception catch (_) {
      return GlobalResponse(
          isValid: false,
          executionMessage: await "Failed to load information".encrypted());
    }
  }

  @override
  Future<BinimoyResetPINResp> binimoyResetPIN(GlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/${getBaseUri()}/IBServices.svc/ResetIDTPPin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyResetPINResp.fromJson(decryptedJson);
      } else {
        return BinimoyResetPINResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return BinimoyResetPINResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<BinimoyUserModel> getBinimoyUserDetails(GlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/IDTP_GetUserDetail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyUserModel.fromJson(decryptedJson);
      } else {
        return BinimoyUserModel(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load user binimoy data"));
      }
    } on Exception catch (_) {
      return BinimoyUserModel(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<RtpCreateResponseModel> getCreateRTPRequest(
      RTPRequestModel request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/${getBaseUri()}/IBServices.svc/IDTP_CreateRTP'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return RtpCreateResponseModel.fromJson(decryptedJson);
      } else {
        return RtpCreateResponseModel(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load create RTP"));
      }
    } on Exception catch (_) {
      return RtpCreateResponseModel(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load create RTP"));
    }
  }

  @override
  Future<BinimoyChangePINResp> binimoyChangePIN(
      BinimoyChangePINReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/${getBaseUri()}/IBServices.svc/ChangeIDTPPin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyChangePINResp.fromJson(decryptedJson);
      } else {
        return BinimoyChangePINResp(
            isValid: false, executionMessage: "Failed to load create RTP");
      }
    } on Exception catch (_) {
      return BinimoyChangePINResp(
          isValid: false, executionMessage: "Failed to load create RTP");
    }
  }

  @override
  Future<GlobalResponse> getAddBinimoyAccountResponse(
      BinimoyAddAccount request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/${getBaseUri()}/IBServices.svc/AddIDTPAccount'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return GlobalResponse.fromJson(decryptedJson);
      } else {
        return GlobalResponse(
            isValid: false,
            executionMessage: await "Failed to load information".encrypted());
      }
    } on Exception catch (_) {
      return GlobalResponse(
          isValid: false,
          executionMessage: await "Failed to load information".encrypted());
    }
  }

  @override
  Future<GlobalResponse> getBinimoyDirectFTResponse(
      BinimoyDirectPayRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/${getBaseUri()}/IBServices.svc/IDTP_DirectPay'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return GlobalResponse.fromJson(decryptedJson);
      } else {
        return GlobalResponse(
            isValid: false, executionMessage: "Binimoy Direct Pay Failed");
      }
    } on Exception catch (_) {
      return GlobalResponse(
          isValid: false, executionMessage: "Binimoy Direct Pay Failed");
    }
  }

  @override
  Future<RtpListResponseModel> getRequestedRTPList(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/IDTP_GetRequestToPay'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return RtpListResponseModel.fromJson(decryptedJson);
      } else {
        return RtpListResponseModel(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "No Request Found"));
      }
    } on Exception catch (_) {
      return RtpListResponseModel(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "No Request Found"));
    }
  }

  @override
  Future<CommonGlobalResponse> getRTPRequestAcceptRejectResponse(
      BinimoyAcceptRejectRtpDom request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/IDTP_AcceptRejectRTP'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to Submit Request"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to Submit Request"));
    }
  }

  @override
  Future<BinimoyDefaultAccount> getBinimoyUserDefaultAccount(
      GlobalRequestInnerModel request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/GetIDTPDefaultAccount'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyDefaultAccount.fromJson(decryptedJson);
      } else {
        return BinimoyDefaultAccount(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "No Request Found"));
      }
    } on Exception catch (_) {
      return BinimoyDefaultAccount(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "No Request Found"));
    }
  }

  @override
  Future<CommonGlobalResponse> getCreateBinimoyUser(
      CreateBinimoyReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWBinimoy/api/CreateBinimoyUser'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "No Request Found"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "No Request Found"));
    }
  }

  @override
  Future<BinimoySetDefaultAccountResponse> setDefaultBinimoyAccount(
      BinimoySetDefaultAccountRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/${getBaseUri()}/IBServices.svc/SetIDTPDefaultAccount'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoySetDefaultAccountResponse.fromJson(decryptedJson);
      } else {
        return BinimoySetDefaultAccountResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return BinimoySetDefaultAccountResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<BinimoyProfileDetaiResp> getBinimoyProfileDetail(
      CommonGlobalRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWBinimoy/api/GetBinimoyUserAccountDetail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return BinimoyProfileDetaiResp.fromJson(decryptedJson);
      } else {
        return BinimoyProfileDetaiResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return BinimoyProfileDetaiResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<CurrencyResponseDom> getCurrency(CurrencyRequestDom request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/GetCurrencyList'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CurrencyResponseDom.fromJson(decryptedJson);
      } else {
        return CurrencyResponseDom(
            globalResponse: GlobalResponse(
                isValid: false, executionMessage: "Failed to load currency"));
      }
    } on Exception catch (_) {
      return CurrencyResponseDom(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load currency"));
    }
  }

  @override
  Future<CommonGlobalResponse> uploadBeneficiaryImageRequest(
      UploadBeneficiaryImageRequest request) async {
    try {
      Response response = await post(
        Uri.parse(
            '$endpoint/IBMWBeneficiary/api/Beneficiary/uploadBeneficiaryImage'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final mainResponse =
            CommonGlobalResponse.fromJson(jsonDecode(response.body));
        mainResponse.globalResponse = GlobalResponse(
            isValid: mainResponse.globalResponse!.isValid,
            executionMessage: await mainResponse
                .globalResponse!.executionMessage!
                .decrypted());
        return mainResponse;
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: 'Failed to upload beneficiary image'),
            data: null);
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: 'Failed to upload beneficiary image'),
          data: null);
    }
  }

  @override
  Future<SixDigitLoginPinRegisterResponseDOM> getSixDigitPinRegistrationPin(
      SixDigitLoginPinRegisterRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/RegisterLoginPin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return SixDigitLoginPinRegisterResponseDOM.fromJson(decryptedJson);
      } else {
        return SixDigitLoginPinRegisterResponseDOM(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to register PIN Login"));
      }
    } on Exception catch (_) {
      return SixDigitLoginPinRegisterResponseDOM(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: "Failed to register PIN Login"));
    }
  }

  @override
  Future<CommonGlobalResponse> enableDisableSixDigitLogin(
      SixDigitLoginPinEnableRequestDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Settings/EnableLoginPin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to change PIN Login Status"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: "Failed to change PIN Login Status"));
    }
  }

  @override
  Future<AppLoginRes> getApplicationSixDigitLogin(
      SixDigitLoginDOM request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWAcctService/api/Login/PinLogin'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );
      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return AppLoginRes.fromJson(decryptedJson);
      } else {
        return AppLoginRes(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: await "PIN login failed".encrypted()),
            data: null);
      }
    } on Exception catch (_) {
      return AppLoginRes(
          globalResponse: GlobalResponse(
              isValid: false,
              executionMessage: await "PIN login failed".encrypted()),
          data: null);
    }
  }

  @override
  Future<CommonGlobalResponse> getRegistrationByAccountV2(
      RegistrationByAccountV2 request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/registrationByAccountV2'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<SelfRegVerifyAccountResp> getSelfRegVerifyAccount(
      SelfRegVerifyAccountReq request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/selfRegVerifyAccountV2'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return SelfRegVerifyAccountResp.fromJson(decryptedJson);
      } else {
        return SelfRegVerifyAccountResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return SelfRegVerifyAccountResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<CommonGlobalResponse> getValidateSMSEmailOTP(
      SelfRegVerifyMobileRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/validateSMSEmailOTP'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return CommonGlobalResponse.fromJson(decryptedJson);
      } else {
        return CommonGlobalResponse(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return CommonGlobalResponse(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }

  @override
  Future<SendOtpBySmsEmailResp> getSendOtpBySmsEmail(
      SelfRegVerifyMobileRequest request) async {
    try {
      Response response = await post(
        Uri.parse('$endpoint/IBMWSELFREG/self_onboard/sendOtpBySmsEmail'),
        headers: await getReqHeader,
        body: json.encode(request.toJson()),
      );

      log('${response.headers}');
      log('${response.request} : ${response.statusCode}');
      log(json.encode(request.toJson()));
      log(response.body);

      if (response.statusCode == 200) {
        final decryptedJson =
            await AppHelper.decryptDataObject(jsonDecode(response.body));
        return SendOtpBySmsEmailResp.fromJson(decryptedJson);
      } else {
        return SendOtpBySmsEmailResp(
            globalResponse: GlobalResponse(
                isValid: false,
                executionMessage: "Failed to load information"));
      }
    } on Exception catch (_) {
      return SendOtpBySmsEmailResp(
          globalResponse: GlobalResponse(
              isValid: false, executionMessage: "Failed to load information"));
    }
  }
}

enum AccountType { Transferable }

final apiServiceProvider = Provider<APIServiceImpl>((ref) => APIServiceImpl());
