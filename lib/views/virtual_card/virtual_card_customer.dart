import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/view_model/virtual_card_view_model.dart';
import 'package:tuple/tuple.dart';

class VirtualCardCustomer extends ConsumerStatefulWidget {
  Tuple3<CardType, CardProducts, AccountInfoData?> args;
  VirtualCardCustomer({super.key, required this.args});

  @override
  ConsumerState<VirtualCardCustomer> createState() =>
      _VirtualCardCustomerState();
}

class _VirtualCardCustomerState extends ConsumerState<VirtualCardCustomer>
    with OTPInputWidgetCallback {
  VirtualCardCustomerResData? customerInfo;
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    final virtualCardTypeProvider = ref.watch(
        virtualCustomerDetails(Tuple2(widget.args.item3, widget.args.item2)));

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).new_virtual_card, false),
            Expanded(
              child: virtualCardTypeProvider.when(data: (data) {
                if (data.data != null) {
                  VirtualCardCustomerResData? item = data.data!;
                  customerInfo = data.data!;
                  return Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                customerItem(
                                    S.of(context).name, item.fullName!),
                                customerItem("Name will display on card",
                                    item.fullName!),
                                customerItem(
                                    S.of(context).nation_id, item.nidNum!),
                                customerItem(
                                    S.of(context).date_birth, item.dtOfBirth!),
                                customerItem(
                                    S.of(context).mobileNumber, item.mobile!),
                                customerItem(S.of(context).email, item.email!),
                                customerItem(S.of(context).father_name,
                                    item.fatherName!),
                                customerItem(S.of(context).mother_name,
                                    item.motherName!),
                              ],
                            ),
                          ),
                        ),
                      ),
                      CustomButton(
                        text: S.of(context).next,
                        onPressed: () {
                          submitForm();
                        },
                      )
                    ],
                  );
                } else {
                  return noDataFoundWidget(
                      context, S.of(context).failed_load_info);
                }
              }, error: (Object error, StackTrace stackTrace) {
                return noDataFoundWidget(
                    context, S.of(context).failed_load_info);
              }, loading: () {
                return Center(
                  child: Lottie.asset("assets/json/ic_mtb_loader.json",
                      height: 150.0),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget customerItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textSmall.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
            Text(
              value,
              style: textBodyBold,
            ),
            SizedBox(
              height: minHeight,
            )
          ],
        ),
      ),
    );
  }

  Future<void> submitForm({isResent = false}) async {
    AppHelper.showLoader(context, loader);
    SendOTPData otpRequest = SendOTPData(
        purpose: await OTPPurposeTypeIdConstants.virtualCardPurpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.virtualCardOtpId
            .toString()
            .encrypted(),
        isOTPForCardMobile: false,
        isResent: isResent,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted());
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);

    if (!isResent && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode);
      } else {
        showCustomSnackBar(
            context,
            (await response.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
    } else {
      AppHelper.handleExecutionFailed(context, response!.globalResponse);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    final response = await ref.read(createVirtualCardProvider(
            CreateVirtualCardReqData(
                acctNum:
                    await '${widget.args.item3 != null ? widget.args.item3!.accountNo : ""}'
                        .encrypted(),
                details: CreateVirtualCardReqDetails(
                  cardType: CreateVirtualCardReqCardType(
                      id: await '${widget.args.item1.cardTypeId}'.encrypted()),
                  customerCode: await customerInfo!.customerCode!.encrypted(),
                  emailId: await customerInfo!.email!.encrypted(),
                  ibAcctTypeId: await customerInfo!.ibAcctTypeId!.encrypted(),
                  mobileNum: await customerInfo!.mobile!.encrypted(),
                  nameOnCard: await customerInfo!.fullName!.encrypted(),
                  productType: CreateVirtualCardReqCardType(
                      id: await '${widget.args.item2.productTypeId}'
                          .encrypted()),
                ),
                otpInfo: OtpInfo(
                    oTPGenerationReferenceCode: userOtpRefCode,
                    purpose: await OTPPurposeTypeIdConstants.virtualCardPurpose
                        .encrypted(),
                    userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Virtual card created successfully',
          message: await response.globalResponse!.executionMessage!.decrypted(),
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (response.globalResponse != null &&
          response.globalResponse!.executionMessage != null) {
        final data = SuccessFailedDom(
            isSuccess: false,
            title: 'Virtual card creation failed',
            message:
                await response.globalResponse!.executionMessage!.decrypted(),
            buttonType: ButtonType.home);
        Navigator.of(context)
            .pushNamed('/CommonSuccessFailedScreen', arguments: data);
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(isResent: true);
  }
}
