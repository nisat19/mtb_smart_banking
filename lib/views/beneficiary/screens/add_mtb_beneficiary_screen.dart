/*
 * Created on Wed Oct 09 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/account_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/card_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class AddMtbBeneficiaryScreen extends ConsumerStatefulWidget {
  const AddMtbBeneficiaryScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddMtbBeneficiaryScreenState();
}

class _AddMtbBeneficiaryScreenState
    extends ConsumerState<AddMtbBeneficiaryScreen>
    implements OTPInputWidgetCallback {
  final selectBeneficiaryTypeLblProvider = StateProvider<String>((ref) => '');
  final selectBeneficiaryTypePositionProvider = StateProvider<int>((ref) => -1);
  final accountCardHolderNameProvider = StateProvider((ref) => '');

  final inputBeneficiaryAccountCardController = TextEditingController();
  final inputNickNameController = TextEditingController();

  late FocusNode beneficiaryFieldFocus;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String otpreferenceCode = "";

  @override
  void initState() {
    inputBeneficiaryAccountCardController.addListener(() {
      if (ref.read(selectBeneficiaryTypePositionProvider) == 0) {
        if (inputBeneficiaryAccountCardController.text.length == 13) {
          getAccountHolderName(
              context, inputBeneficiaryAccountCardController.text);
        } else {
          ref.read(accountCardHolderNameProvider.notifier).state = '';
        }
      } else {
        if (inputBeneficiaryAccountCardController.text.length == 16) {
          getCardHolderName(
              context, inputBeneficiaryAccountCardController.text, 'OWN');
        } else {
          ref.read(accountCardHolderNameProvider.notifier).state = '';
        }
      }
    });
    beneficiaryFieldFocus = FocusNode();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final selectBeneficiaryTypeLbl =
        ref.watch(selectBeneficiaryTypeLblProvider);
    final selectBeneficiaryTypePosi =
        ref.watch(selectBeneficiaryTypePositionProvider);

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
            extendedAppbar(context, 'Add MTB Beneficiary', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          widgetTitle(context, 'Select Beneficiary Type'),
                          InkWell(
                            onTap: () => {_settingModalBottomSheet(context)},
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: Text(
                                        selectBeneficiaryTypeLbl.isEmpty
                                            ? S.of(context).select_type
                                            : selectBeneficiaryTypeLbl,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                    ),
                                  ),
                                  const TrailingDownArrorWidget()
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Container(
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Form(
                                key: formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField(
                                              controller:
                                                  inputBeneficiaryAccountCardController,
                                              focusNode: beneficiaryFieldFocus,
                                              keyboardType:
                                                  TextInputType.number,
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty ||
                                                    value.length < 11) {
                                                  return 'Enter a valid ${selectBeneficiaryTypePosi == 0 ? 'Account' : 'Card'} No';
                                                }
                                                return null;
                                              },
                                              decoration: InputDecoration(
                                                  hintText:
                                                      'Enter Valid MTB ${selectBeneficiaryTypePosi == 0 ? 'Account' : 'Card'}',
                                                 
                                                  hintStyle: textBody.copyWith(
                                                      color: Colors
                                                          .grey.shade400)),
                                              inputFormatters: [
                                                LengthLimitingTextInputFormatter(
                                                    16),
                                                FilteringTextInputFormatter
                                                    .allow(RegExp("[0-9]")),
                                              ]),
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              if (selectBeneficiaryTypePosi ==
                                                  0) {
                                                if (inputBeneficiaryAccountCardController
                                                        .text.length <
                                                    11) {
                                                  showCustomSnackBar(
                                                      context,
                                                      S
                                                          .of(context)
                                                          .not_valid_number,
                                                      isWarning: true);
                                                  beneficiaryFieldFocus
                                                      .requestFocus();
                                                } else {
                                                  getAccountHolderName(
                                                      context,
                                                      inputBeneficiaryAccountCardController
                                                          .text);
                                                }
                                              } else {
                                                if (inputBeneficiaryAccountCardController
                                                        .text.length <
                                                    16) {
                                                  showCustomSnackBar(
                                                      context,
                                                      S
                                                          .of(context)
                                                          .not_valid_number,
                                                      isWarning: true);
                                                  beneficiaryFieldFocus
                                                      .requestFocus();
                                                } else {
                                                  getCardHolderName(
                                                      context,
                                                      inputBeneficiaryAccountCardController
                                                          .text,
                                                      'OWN');
                                                }
                                              }
                                            },
                                            icon: Icon(
                                              Icons.search,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              size: 32,
                                            ))
                                      ],
                                    ),
                                    Visibility(
                                      visible: ref
                                          .watch(accountCardHolderNameProvider)
                                          .isNotEmpty,
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(top: 8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Account Holder Name',
                                              style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                              ),
                                            ),
                                            Text(
                                              ref.watch(
                                                  accountCardHolderNameProvider),
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    TextFormField(
                                      controller: inputNickNameController,
                                      keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Nick name required for save';
                                        }
                                        return null;
                                      },
                                      decoration: const InputDecoration(
                                          hintText: 'Beneficiary Nick Name',
                                         ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: minHeight * 2,
                          ),
                          Text(
                            'You can add only MTB Valid ${selectBeneficiaryTypePosi == 0 ? 'Account' : 'Card'}',
                            style: textSmall.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                          )
                        ],
                      ),
                    ),
                  )),
                  CustomButton(
                    onPressed: () {
                      if (formKey.currentState != null &&
                          formKey.currentState!.validate()) {
                        generateOTPForAddBeneficiary(selectBeneficiaryTypePosi);
                      }
                      //generateOTPForStopCheque();
                    },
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

  //Select Beneficiary Type
  Future<void> _settingModalBottomSheet(context) async {
    List<CommonModel> response = await ref.read(transferTypeProvider.future);
    final selectedRadio = ref.read(selectBeneficiaryTypePositionProvider);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(bottomSheetCornerRadiusSize),
            topRight: Radius.circular(bottomSheetCornerRadiusSize),
          ),
        ),
        builder: (BuildContext bc) {
          return ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize)),
            child: Padding(
              padding: Platform.isAndroid
                  ? const EdgeInsets.only(bottom: 8)
                  : const EdgeInsets.only(bottom: 44),
              child: Container(
                // clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16))),
                child: Wrap(
                  children: <Widget>[
                    const BottomSheetTitle(
                      titleString: 'Select Beneficiary Type',
                    ),
                    ListTile(
                        leading: Icon(
                          Icons.account_balance,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(
                          response[0].name,
                          style: textTitleGray14.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        trailing: Radio(
                            value: 0,
                            groupValue: selectedRadio,
                            activeColor: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        onTap: () {
                          Navigator.pop(context);
                          ref
                              .read(selectBeneficiaryTypePositionProvider
                                  .notifier)
                              .state = 0;
                          ref
                              .read(selectBeneficiaryTypeLblProvider.notifier)
                              .update((state) => response[0].name);
                        }),
                    CustomDivider(
                      dividerColor: Colors.grey.shade300,
                      horizontalPadding: 16.0,
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.credit_card,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(response[1].name,
                          style: textTitleGray14.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary)),
                      trailing: Radio(
                          value: 1,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        Navigator.pop(context);
                        ref
                            .read(
                                selectBeneficiaryTypePositionProvider.notifier)
                            .state = 1;
                        ref
                            .read(selectBeneficiaryTypeLblProvider.notifier)
                            .update((state) => response[1].name);
                      },
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  //Acount Holder Name by account
  Future<void> getAccountHolderName(context, String accountNumber) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    AccountHolderNameServiceResponseDOM responseDOM =
        await ref.read(mtbAccountHolderNameIBMWProvider(accountNumber).future);
    AppHelper.hideLoader(loader);
    if (responseDOM.globalResponse.isValid!) {
      ref.read(accountCardHolderNameProvider.notifier).state =
          responseDOM.data!.accountName ?? '';
    } else {
      ref.read(accountCardHolderNameProvider.notifier).state = '';
      AppHelper.handleExecutionFailed(context, responseDOM.globalResponse);
    }
  }

  //Card Holder name by Card Number and bank type
  Future<void> getCardHolderName(
      context, String cardNumber, String bankType) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    CardHolderNameNewResponsetDOM responseDOM = await ref.read(
        mtbCardHolderNameIBMWProvider(Tuple2(cardNumber, bankType)).future);
    AppHelper.hideLoader(loader);
    if (responseDOM.globalResponse.isValid!) {
      ref.read(accountCardHolderNameProvider.notifier).state =
          responseDOM.data!.nameOnCard ?? '';
    } else {
      ref.read(accountCardHolderNameProvider.notifier).state = '';
      AppHelper.handleExecutionFailed(context, responseDOM.globalResponse);
    }
  }

  //Generate OTP For Add Account Card beneficiary
  Future<void> generateOTPForAddBeneficiary(int beneficiaryType) async {
    AppHelper.unfocus();
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: beneficiaryType == 0
                ? await OTPPurposeTypeIdConstants.mtbAccountOtpPurpose
                    .encrypted()
                : await OTPPurposeTypeIdConstants.mtbCardOtpPurpose.encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: beneficiaryType == 0
                ? await OTPPurposeTypeIdConstants.mtbAccounteOtpID
                    .toString()
                    .encrypted()
                : await OTPPurposeTypeIdConstants.mtbCardOtpID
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
            name: '${beneficiaryType == 0 ? 'Account' : 'Card'} No',
            value: beneficiaryType == 0
                ? inputBeneficiaryAccountCardController.text
                : inputBeneficiaryAccountCardController.text.maskingCard()),
        NameValuePairModel(
          name: '${beneficiaryType == 0 ? 'Account' : 'Card'} Holder Name',
          value: ref.read(accountCardHolderNameProvider),
        ),
        NameValuePairModel(
            name: 'Beneficiary Nick Name', value: inputNickNameController.text),
      ];
      otpreferenceCode = response.data!.oTPReferenceCode!;

      ref.read(progressProvider.notifier).state = 0.0;
      ref.read(progressValueProvider.notifier).state = 120;
      if (context.mounted) {
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, otpreferenceCode);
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
        purpose: ref.read(selectBeneficiaryTypePositionProvider) == 0
            ? await OTPPurposeTypeIdConstants.mtbAccountOtpPurpose.encrypted()
            : await OTPPurposeTypeIdConstants.mtbCardOtpPurpose.encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: ref.read(selectBeneficiaryTypePositionProvider) == 0
            ? await 'MTBACCOUNT'.encrypted()
            : await 'MTBCARD'.encrypted(),
        beneficiaryType: ref.read(selectBeneficiaryTypePositionProvider) == 0
            ? await 'Account'.encrypted()
            : await 'Card'.encrypted(),
        beneficiaryAccountNo:
            await inputBeneficiaryAccountCardController.text.encrypted(),
        beneficiaryAccountNickName:
            await inputNickNameController.text.encrypted(),
        beneficiaryAccountName:
            await ref.read(accountCardHolderNameProvider).encrypted(),
        beneficiaryMobileNo: '',
        beneficiaryEmailAddress: '',
        beneficiaryId: '',
        beneficiaryBankId: '',
        beneficiaryBankCode: '',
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
        mfsBenSaveOrDeleteProvider(Tuple7(
                bendata,
                tokenData,
                '',
                '',
                '',
                ref.read(selectBeneficiaryTypePositionProvider) == 0
                    ? await 'MTBACCOUNT'.encrypted()
                    : await 'MTBCARD'.encrypted(),
                'Save'))
            .future);
    AppHelper.hideLoader(loader);

    if (response!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title:
              '${ref.read(selectBeneficiaryTypePositionProvider) == 0 ? 'Account' : 'Card'} Beneficiary Added',
          message: 'Beneficiary Added Successfully',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: ref.read(selectBeneficiaryTypePositionProvider) == 0
                ? await OTPPurposeTypeIdConstants.mtbAccountOtpPurpose
                    .encrypted()
                : await OTPPurposeTypeIdConstants.mtbCardOtpPurpose.encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: ref.read(selectBeneficiaryTypePositionProvider) == 0
                ? await OTPPurposeTypeIdConstants.mtbAccounteOtpID
                    .toString()
                    .encrypted()
                : await OTPPurposeTypeIdConstants.mtbCardOtpID
                    .toString()
                    .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: otpreferenceCode,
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
