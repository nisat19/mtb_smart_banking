import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/beneficiary_image_upload.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';
/*
 * Created on Sat Jan 18 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Modified By: Nadia Akbar tumpa on Mon Feb 17 2025 for ben image upload
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class BeneficiaryList extends ConsumerStatefulWidget {
  BeneficiarySelectionCallback callback;
  String beneficiaryFor;
  CardFloattingButtonCallback cardFloattingButtonCallback;
  String removalTag;
  BeneficiaryList(
      {super.key,
      required this.callback,
      required this.beneficiaryFor,
      required this.cardFloattingButtonCallback,
      required this.removalTag});

  @override
  ConsumerState<BeneficiaryList> createState() => _BeneficiaryListState();
}

class _BeneficiaryListState extends ConsumerState<BeneficiaryList>
    with OTPInputWidgetCallback {
  final ScrollController _scrollController = ScrollController();
  final dataList =
      StateProvider<List<MTBOtherAccountBeneficiaryResponseData>>((ref) => []);
  late OverlayEntry loader;
  final beneficiaryForState = StateProvider<String>((ref) => "");
  final beneficiaryDataState =
      StateProvider<MTBOtherAccountBeneficiaryResponseData>(
          (ref) => MTBOtherAccountBeneficiaryResponseData());
  String userOtpRefCode = '';
  File? _image; // Variable to hold the selected image
  final ImagePicker _picker = ImagePicker();
  Codec<String, String> stringToBase64 = utf8.fuse(base64);

  @override
  void initState() {
    _scrollController.addListener(_scrollListener);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initDataSet();
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      // Scrolling down
      widget.cardFloattingButtonCallback.onFloattingButtonVisible(false);
    } else {
      // Scrolling up
      widget.cardFloattingButtonCallback.onFloattingButtonVisible(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dataItmes = ref.watch(dataList);

    return Container(
        height: double.infinity,
        padding: const EdgeInsets.all(8.0),
        child: dataItmes.isNotEmpty
            ? Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Please swipe to left from right to delete',
                      style: textBodyBold,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: dataItmes.length,
                        itemBuilder: (context, i) =>
                            // MTBOtherAccountBeneficiaryResponseData data = dataItmes[i];
                            //  dataItmes[i].beneficiaryImage = stringToBase64.decode(data.beneficiaryImage!),
                            beneficiaryItem(dataItmes[i], i)),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppHelper.of(context).emptyView(),
                  Text(S.of(context).no_beneficiary)
                ],
              ));
  }

  // 1311000123325

  Widget beneficiaryItem(
      MTBOtherAccountBeneficiaryResponseData data, int index) {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    try {
      data.beneficiaryImage = data.beneficiaryImage != null &&
              data.beneficiaryImage!.contains('https:')
          ? data.beneficiaryImage ?? ""
          : data.beneficiaryImage != null
              ? stringToBase64.decode(data.beneficiaryImage!)
              : "";
    } catch (_) {}
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        return await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text("Confirm"),
              content: const Text(
                  "Are you sure you want to delete this beneficiary?"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                  child: Text(
                    "No",
                    style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(true);

                    submitFormForOtp(data, widget.beneficiaryFor, false);
                  },
                  child: Text(
                    "Yes",
                    style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
      onDismissed: (direction) {},
      background: Container(
        color: Theme.of(context).colorScheme.primary,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),
      child: InkWell(
        onTap: () {
          widget.callback.onBeneficiarySelection(data, widget.beneficiaryFor);
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                //  InkWell(
                //                   //   onTap: () {
                //                   //     Navigator.of(context).pushNamed(
                //                   //         "/ProfilePhoto",
                //                   //         arguments:
                //                   //             userProfileProvider.profileImage);
                //                   //   },
                //                   //   child: AppHelper.of(context)
                //                   //       .getProfilePicture(
                //                   //           profilePhotoProvider, 3,
                //                   //           borderColor: Theme.of(context)
                //                   //                   .extension<CustomThemes>()
                //                   //                   ?.headerText ??
                //                   //               Colors.white),
                //                   // ),
                InkWell(
                  onTap: () async {
                    String? updatedImage = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BeneficiaryImageUpload(
                          base64ProfileImage: data.beneficiaryImage ?? "",
                          beneficiaryIdStr: data.beneficiaryId.toString(),
                          beneficiaryTypeStr:
                              (data.beneficiaryType ?? "").isNotEmpty
                                  ? data.beneficiaryType!
                                  : widget.beneficiaryFor,
                        ),
                      ),
                    );

                    if (updatedImage != null && updatedImage.isNotEmpty) {
                      updateBeneficiaryImage(index, updatedImage);
                    }
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: data.beneficiaryImage != null
                        ? data.beneficiaryImage!.contains("http")
                            ? FadeInImage.assetNetwork(
                                placeholder: 'assets/gif/spinner.gif',
                                placeholderFit: BoxFit.scaleDown,
                                image: data.beneficiaryImage!,
                                width: minHeight * 3,
                                height: minHeight * 3,
                                fit: BoxFit.cover,
                                imageErrorBuilder:
                                    (context, error, stackTrace) =>
                                        const AddImageWidget())
                            : Image.memory(base64Decode(data.beneficiaryImage!),
                                width: minHeight * 3,
                                height: minHeight * 3,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const AddImageWidget())
                        : const AddImageWidget(),
                  ),
                ),
                const SizedBox(width: 10),

                // IconButton(
                //   icon: Icon(Icons.upload_file),
                //   onPressed: _pickImage,
                //   color: Theme.of(context).colorScheme.primary,
                // ),
                // SizedBox(
                //   width: minHeight,
                //   // Adjust as needed
                // ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.nickName!,
                        style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                      SizedBox(
                        height: minHeight / 2,
                      ),
                      Row(
                        children: [
                          Text(
                            data.beneficiaryAccountNo!,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            width: minHeight / 2,
                          ),
                          FadeInImage.assetNetwork(
                              placeholder: 'assets/gif/spinner.gif',
                              placeholderFit: BoxFit.scaleDown,
                              image: data.bankImage!,
                              width: 20,
                              height: 20,
                              imageErrorBuilder: (context, url, error) => Icon(
                                    Icons.error,
                                    size: 20,
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                  )),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: minHeight,
                ),
                Icon(FontAwesomeIcons.angleRight,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.primaryAltarColor ??
                        Theme.of(context).colorScheme.primary)
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateBeneficiaryImage(int index, String base64Image) {
    setState(() {
      final updatedList = [...ref.read(dataList)]; // Get current data
      updatedList[index].beneficiaryImage = base64Image;
      //updatedList[index] = updatedList[index].copyWith(beneficiaryImage: base64Image);
      ref.read(dataList.notifier).state = updatedList; // Update state
    });
  }

  Future<void> initDataSet(
      {GlobalResponse? globalResponse, bool showLoader = true}) async {
    if (showLoader && mounted) {
      AppHelper.showLoader(context, loader);
    }
    final value =
        await ref.watch(mtbAccountBenProvider(widget.beneficiaryFor).future);
    AppHelper.hideLoader(loader);
    ref.read(dataList.notifier).state = value.item1;
    if (globalResponse != null) {
      AppHelper.handleExecutionFailed(context, globalResponse);
    }
  }

  void submitFormForOtp(MTBOtherAccountBeneficiaryResponseData data,
      String beneficiaryFor, bool isResent) async {
    ref.read(beneficiaryForState.notifier).state = widget.beneficiaryFor;
    ref.read(beneficiaryDataState.notifier).state = data;

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
      purpose: await 'Remove Beneficiary'
          .encrypted(), //await purposeString.encrypted(),
      oTPType: await AppHelper.getEncypted("1"),
      oTPId: await '19'.encrypted(), //purposeInt.toString().encrypted(),
      isOTPForCardMobile: false,
      isResent: isResent,
      appsReferenceCode: await appSignature.encrypted(),
      oTPReferenceCode:
          userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
    );
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (!isResent && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Account Name', value: data.beneficiaryName ?? ''),
          NameValuePairModel(
              name: 'Account Number', value: data.beneficiaryAccountNo ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, response?.globalResponse);
      }
    }
  }

  Future<void> removeBeneficiary(String otpValue) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await otpValue.encrypted(),
        purpose: await 'Remove Beneficiary'.encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: widget.beneficiaryFor == "ALLMFS"
            ? await ref.read(beneficiaryDataState).beneficiaryType!.encrypted()
            : widget.beneficiaryFor,
        beneficiaryType: widget.beneficiaryFor == "ALLMFS"
            ? await ref.read(beneficiaryDataState).beneficiaryType!.encrypted()
            : widget.removalTag,
        beneficiaryAccountNo: await ref
            .read(beneficiaryDataState)
            .beneficiaryAccountNo!
            .encrypted(),
        beneficiaryAccountNickName: await ref
            .read(beneficiaryDataState)
            .nickName!
            .toString()
            .encrypted(),
        beneficiaryAccountName: await ref
            .read(beneficiaryDataState)
            .beneficiaryName!
            .toString()
            .encrypted(),
        beneficiaryMobileNo: await ref
            .read(beneficiaryDataState)
            .beneficiaryAccountNo!
            .toString()
            .encrypted(),
        beneficiaryEmailAddress: await ref
            .read(beneficiaryDataState)
            .emailAddress!
            .toString()
            .encrypted(),
        beneficiaryId: await ref
            .read(beneficiaryDataState)
            .beneficiaryId!
            .toString()
            .encrypted(),
        beneficiaryBankId:
            await ref.read(beneficiaryDataState).bankId!.toString().encrypted(),
        beneficiaryBankCode: await ref
            .read(beneficiaryDataState)
            .bankCode!
            .toString()
            .encrypted(),
        beneficiaryDistrictId: await ref
            .read(beneficiaryDataState)
            .districtId!
            .toString()
            .encrypted(),
        beneficiaryBranchId: await ref
            .read(beneficiaryDataState)
            .branchId!
            .toString()
            .encrypted(),
        beneficiaryRoutingNo: await ref
            .read(beneficiaryDataState)
            .routingNo!
            .toString()
            .encrypted(),
        beneficiaryIdentificationNo: await "".encrypted(),
        beneficiaryServiceTypeId: await ref
            .read(beneficiaryDataState)
            .accountTypeId!
            .toString()
            .encrypted(),
        beneficiaryStatus: await "".encrypted());

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                ref.read(mfsServiceTypeStrValue), 'Delete'))
            .future);
    // AppHelper.hideLoader(loader);

    // showCustomSnackBar(context, msg);
    initDataSet(globalResponse: response?.globalResponse, showLoader: false);
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    log("refCode 1 : $refCode");
    removeBeneficiary(value);
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitFormForOtp(
        ref.read(beneficiaryDataState), ref.read(beneficiaryForState), true);
  }

  // Function to go image selection view
  Future<void> _pickImage() async {
    //int index
    Navigator.of(context).pushNamed("/BeneficiaryImageUpload", arguments: '');
  }

  @override
  void onBeneficiaryImageSelection(String base64ImageString) {
    // TODO: implement onBeneficiaryImageSelection
  }
}

mixin BeneficiarySelectionCallback {
  void onBeneficiarySelection(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor);

  void onBeneficiaryRemove(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor);
}
