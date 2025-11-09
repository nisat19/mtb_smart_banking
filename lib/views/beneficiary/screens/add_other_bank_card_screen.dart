/*
 * Created on Mon Oct 14 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/bank_response_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:tuple/tuple.dart';

import '../../auth/model/verify_otp.dart';

class AddOtherBankCardScreen extends ConsumerStatefulWidget {
  const AddOtherBankCardScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddOtherBankCardScreenState();
}

class _AddOtherBankCardScreenState extends ConsumerState<AddOtherBankCardScreen>
    implements OTPInputWidgetCallback {
  //Variable Decleration
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController inputBeneficiaryCardController =
      TextEditingController();
  final TextEditingController inputBeneficiaryNameController =
      TextEditingController();
  final TextEditingController inputBeneficiaryNickNameController =
      TextEditingController();
  late FocusNode beneficiaryFieldFocus = FocusNode();
  final isBeneficiaryBankOkayProvider = StateProvider<bool>((ref) => false);
  final selectedBankPosiProvider = StateProvider((ref) => -1);
  final selectedBankProvider = StateProvider((ref) => '');
  String bankId = '';
  String bankCode = '';
  String userOtpRefCode = "";

  @override
  Widget build(BuildContext context) {
    final bankName = ref.watch(selectedBankProvider);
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
            extendedAppbar(context, 'Add Other Card Beneficiary', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            widgetTitle(context, 'Beneficiary Card'),
                            Container(
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Form(
                                  key: formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextFormField(
                                          controller:
                                              inputBeneficiaryCardController,
                                          focusNode: beneficiaryFieldFocus,
                                          keyboardType: TextInputType.number,
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty ||
                                                value.length < 11) {
                                              return 'Not valid Card No';
                                            }
                                            return null;
                                          },
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              fontWeight: FontWeight.w200),
                                          decoration: const InputDecoration(
                                            hintText: 'Enter Valid Card No',
                                          ),
                                          inputFormatters: [
                                            LengthLimitingTextInputFormatter(
                                                21),
                                            FilteringTextInputFormatter.allow(
                                                RegExp("[0-9]")),
                                          ]),
                                      SizedBox(
                                        height: minHeight,
                                      ),
                                      TextFormField(
                                        controller:
                                            inputBeneficiaryNameController,
                                        keyboardType: TextInputType.text,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Beneficiary Name Required';
                                          }
                                          return null;
                                        },
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            fontWeight: FontWeight.w200),
                                        decoration: const InputDecoration(
                                          hintText: 'Beneficiary Name',
                                        ),
                                      ),
                                      SizedBox(
                                        height: minHeight,
                                      ),
                                      TextFormField(
                                        controller:
                                            inputBeneficiaryNickNameController,
                                        keyboardType: TextInputType.text,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Nick Name Required';
                                          }
                                          return null;
                                        },
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            fontWeight: FontWeight.w200),
                                        decoration: const InputDecoration(
                                          hintText: 'Nick Name',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: minHeight),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  widgetTitle(context,
                                      S.of(context).receiver_bank_name),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: InkWell(
                                      onTap: () => {getBankList(context, ref)},
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0, horizontal: 8.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                bankName.isEmpty
                                                    ? 'Select Bank'
                                                    : bankName,
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                            ),
                                            const TrailingDownArrorWidget()
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  CustomButton(
                    onPressed: ref.watch(isBeneficiaryBankOkayProvider)
                        ? () {
                            if (formKey.currentState != null &&
                                formKey.currentState!.validate()) {
                              generateOTPForAddBeneficiary();
                            }
                          }
                        : null,
                    text: 'Save',
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //? Get Bank List api calling
  Future<void> getBankList(context, WidgetRef ref) async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    final selectedRadio = ref.read(selectedBankPosiProvider);
    const transferType = 'BEFTN_CARD_PAYMENT';
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    BankResponseDOM data =
        await ref.read(getBankListProvider(transferType).future);
    AppHelper.hideLoader(loader);
    if (data.data != null && data.data!.isNotEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            return Column(
              children: [
                const BottomSheetTitle(titleString: 'Select Bank'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      // physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length,
                      itemBuilder: (BuildContext context, int index) {
                        BankData bankData = data.data![index];
                        return ListTile(
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                          leading: FadeInImage.assetNetwork(
                            placeholder: 'assets/gif/spinner.gif',
                            placeholderFit: BoxFit.scaleDown,
                            image: bankData.image!,
                            width: 40,
                            height: 40,
                            imageErrorBuilder: (context, url, error) => Icon(
                              Icons.camera_alt,
                              size: 40,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          title: Text(
                            bankData.bankName ?? '',
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref.read(selectedBankProvider.notifier).state =
                                bankData.bankName ?? '';
                            ref.read(selectedBankPosiProvider.notifier).state =
                                index;
                            bankId = bankData.iD.toString();
                            bankCode = bankData.bankCode.toString();
                            ref
                                .read(isBeneficiaryBankOkayProvider.notifier)
                                .state = bankId
                                    .isNotEmpty &&
                                bankCode.isNotEmpty;
                            Navigator.pop(context);
                          },
                        );
                      }),
                ),
              ],
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }

  //Generate OTP For Add Account  beneficiary
  Future<void> generateOTPForAddBeneficiary() async {
    AppHelper.unfocus();
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.addOtherBankCardOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.addOtherBankCardOtpId
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: false,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: "",
            preTxn: null))
        .future);
    AppHelper.hideLoader(loader);

    if (response != null && response.globalResponse!.isValid!) {
      // AppHelper.of(context).showOTPBottomModal(this);
      List<NameValuePairModel> transferData = [
        NameValuePairModel(
            name: 'Beneficiary Card No',
            value: inputBeneficiaryCardController.text.maskingCard()),
        NameValuePairModel(
          name: 'Beneficiary Name',
          value: inputBeneficiaryNameController.text,
        ),
        NameValuePairModel(
          name: 'Nick Name',
          value: inputBeneficiaryNickNameController.text,
        )
      ];
      userOtpRefCode = response.data!.oTPReferenceCode!;

      ref.read(progressProvider.notifier).state = 0.0;
      ref.read(progressValueProvider.notifier).state = 120;
      if (context.mounted) {
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).failed_process);
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    late OverlayEntry loader = AppHelper.overlayLoader(context);
    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: refCode,
        userOTPValue: await value.encrypted(),
        purpose: await OTPPurposeTypeIdConstants.addOtherBankCardOtpPurpose
            .encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: await 'OBCARD'.encrypted(),
        beneficiaryType: await 'CARD'.encrypted(),
        beneficiaryAccountNo:
            await inputBeneficiaryCardController.text.encrypted(),
        beneficiaryAccountNickName:
            await inputBeneficiaryNameController.text.encrypted(),
        beneficiaryAccountName:
            await inputBeneficiaryNameController.text.encrypted(),
        beneficiaryMobileNo: '',
        beneficiaryEmailAddress: '',
        beneficiaryId: '',
        beneficiaryBankId: await bankId.encrypted(),
        beneficiaryBankCode: await bankCode.encrypted(),
        beneficiaryDistrictId: '',
        beneficiaryBranchId: '',
        beneficiaryRoutingNo: '',
        beneficiaryIdentificationNo: '',
        beneficiaryServiceTypeId: '',
        beneficiaryStatus: '');

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                await 'OBCARD'.encrypted(), 'Save'))
            .future);
    AppHelper.hideLoader(loader);

    if (response!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Beneficiary Added',
          message: 'Beneficiary Added Successfully',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.addOtherBankCardOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.addOtherBankCardOtpId
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode,
            preTxn: null))
        .future);
    if (response!.globalResponse!.isValid!) {
      callback.resendAction();
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_process);
    }
    AppHelper.hideLoader(loader);
  }
}
