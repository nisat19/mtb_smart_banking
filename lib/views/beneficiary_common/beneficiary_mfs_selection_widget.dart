import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_common_widgets.dart';
import 'package:mtb_smart_banking/views/mfs/mfs_onetime.dart';
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherBankAccountTransferViewModel.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

//Nadia Akbar Tumpa

final selectedBeneficiaryId = StateProvider<String>((ref) => '');
final selectedBenMobNo = StateProvider<String>((ref) => "");
final selectedBenNickName = StateProvider<String>((ref) => "");
final selectedBenImageUrl = StateProvider<String>((ref) => "");

String appSignature = "";
int deletedItemIndex = 0;

bool filterBenHasNoData = false;

class MfsBeneficiarySelectionWidget extends ConsumerStatefulWidget {
  const MfsBeneficiarySelectionWidget({super.key});

  @override
  ConsumerState<MfsBeneficiarySelectionWidget> createState() =>
      _MfsBeneficiarySelectionWidgetState();
}

class _MfsBeneficiarySelectionWidgetState
    extends ConsumerState<MfsBeneficiarySelectionWidget>
    implements OTPInputWidgetCallback, MFSDialaugeCallBack {
  late OverlayEntry loader;
  List<MTBOtherAccountBeneficiaryResponseData>? mfsBeneficiaryList = [];
  MTBOtherAccountBeneficiaryResponseData deletedBen =
      MTBOtherAccountBeneficiaryResponseData();
  String searchQuery = "";
  List<MTBOtherAccountBeneficiaryResponseData> updatedItems = [];
  late Future<List<MTBOtherAccountBeneficiaryResponseData>> futureMfsBenList;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (Platform.isAndroid) {
      getSignature();
    }

    futureMfsBenList = getMfsSavedBeneficiaryList(context, "ALLMFS");
  }

  Future<List<MTBOtherAccountBeneficiaryResponseData>>
      getMfsSavedBeneficiaryList(context, String beneficiaryFor) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return [];
    }

    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    Tuple2<dynamic, String> data =
        await ref.watch(mfsSavedBenProvider(beneficiaryFor).future);
    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
      mfsBeneficiaryList = data.item1;
      return data.item1;
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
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
            extendedAppbar(context, 'MFS Beneficiary', false, actions: [
              TextButton.icon(
                icon: Icon(Icons.add,
                    size: 20,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.primaryAltarColor ??
                        Theme.of(context)
                            .colorScheme
                            .primary // Set the width of the icon // Set the height of the icon
                    ),
                label: const Text('ADD     '),
                onPressed: () {
                  // Handle the + Add button action
                  ref.read(mfsNameStrValue.notifier).state = '';
                  ref.read(selectedBenNickName.notifier).state = '';
                  ref.read(selectedBenMobNo.notifier).state = '';
                  ref.read(selectedMfsText.notifier).state = '';
                  ref.read(transactionType.notifier).state = '';
                  ref.read(mfsNameStr.notifier).state = '';
                  ref.read(mfsTypeIdInt.notifier).state = 0;
                  ref.read(mfsPurposeStr.notifier).state = '';
                  ref.read(mfsPurposeId.notifier).state = 0;
                  Navigator.of(context)
                      .pushNamed("/MfsBeneficiaryAddWidget")
                      .then((value) async {
                    ref.read(selectedMfsPostion.notifier).state = -1;
                    final futureData =
                        getMfsSavedBeneficiaryList(context, "ALLMFS");
                    final data = await futureData;

                    setState(() {
                      mfsBeneficiaryList = data;
                      futureMfsBenList = futureData;
                    });
                  });
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
              ),
            ]),
            Expanded(child: beneficaryListGenerator()),
          ],
        ),
      ),
    );
  }

  Widget beneficaryListGenerator() {
    // Filter the list based on the search query
    final filteredList = mfsBeneficiaryList!
        .where((item) =>
            item.nickName!.toLowerCase().contains(searchQuery.toLowerCase()) ||
            item.beneficiaryAccountNo!.contains(searchQuery))
        .toList();

    int itemCount = 0;

    if (filterBenHasNoData == true) {
      itemCount = 2;
    }
    return mfsBeneficiaryList != null && mfsBeneficiaryList!.isNotEmpty
        ? ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: (mfsBeneficiaryList!.isEmpty)
                ? itemCount
                : mfsBeneficiaryList!.length +
                    2, //mfsBeneficiaryList!.length + 2, // Adding 2 for the header & search bar

            itemBuilder: (context, index) {
              if (index == 0) {
                // Return the search bar for the second item
                return Padding(
                  padding: const EdgeInsets.only(
                      left: 16,
                      right: 16), //EdgeInsets.symmetric(horizontal: 8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search beneficiary...',
                      suffixIcon: IconButton(
                        icon: Icon(Icons.search,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary),
                        onPressed: () {
                          //if necessary then
                        },
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                );
              } else if (index == 1) {
                // Return the header widget for the first item
                return Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          'Please swipe to left from right to delete',
                          style: textBody.copyWith(
                              color: Colors.purple, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.filter_alt_outlined,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.primaryAltarColor ??
                                Theme.of(context).colorScheme.primary),
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary,
                        onPressed: () {
                          getfutureMfsBenList(context);
                        },
                      ),
                    ],
                  ),
                );
              } else {
                // Ensure the index is within bounds
                if (index - 2 >= filteredList.length)
                  return const SizedBox.shrink();
                // Return the list items
                final beneficiary = filteredList[index - 2];
                //mfsBeneficiaryList![index - 1]; // Adjust index for list item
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
                              child: const Text("No"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop(true);
                                deletedBen = beneficiary;
                                //Navigator.of(context).pop(true);
                                //removeBeneficiary(index - 2);
                                submitFormForOtp();
                              },
                              child: const Text("Yes"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  onDismissed: (direction) {
                    updatedItems = [...mfsBeneficiaryList!];
                    deletedItemIndex = index;
                    updatedItems
                        .removeAt(index - 2); // Adjust index for removal
                    setState(() {
                      mfsBeneficiaryList = updatedItems;
                    });
                  },
                  background: Container(
                    color: Theme.of(context).colorScheme.primary,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),
                  child: Card(
                    margin:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    child: ListTile(
                      // leading: const CircleAvatar(
                      //   backgroundImage: AssetImage('assets/shape.jpg'),
                      // ),
                      leading: AppHelper.of(context)
                          .getNetworkImageWithSize(beneficiary.bankImage ?? ''),
                      title: Text(beneficiary.nickName!),
                      subtitle: Text(beneficiary.beneficiaryAccountNo!),
                      trailing: TextButton(
                        onPressed: () {
                          ref.read(selectedBeneficiaryId.notifier).state =
                              beneficiary.beneficiaryId.toString();
                          ref.read(selectedMfsText.notifier).state =
                              beneficiary.beneficiaryType!;
                          ref.read(selectedBenMobNo.notifier).state =
                              beneficiary.beneficiaryAccountNo!;
                          ref.read(selectedBenNickName.notifier).state =
                              beneficiary.nickName!;
                          ref.read(selectedBenImageUrl.notifier).state =
                              beneficiary.bankImage ?? '';
                          ref.read(transactionType.notifier).state =
                              beneficiary.beneficiaryType!.toUpperCase();

                          ref.read(mfsPurposeStr.notifier).state =
                              beneficiary.purpose ?? '';
                          ref.read(mfsPurposeId.notifier).state =
                              beneficiary.otpId ?? 0;

                          Navigator.of(context)
                              .pushNamed('/MFSTransferFromBenList');
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                            side: BorderSide(
                                color: Theme.of(context).colorScheme.primary),
                          ),
                        ),
                        child: const Text('Transfer'),
                      ),
                    ),
                  ),
                );
              }
            },
          )
        : noDataFoundWidget(context, S.of(context).no_beneficiary);
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> submitFormForOtp() async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await 'Remove Beneficiary'
            .encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await '19'.encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode:
            userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await ''.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await mobNumber.encrypted(),
            amount: await ''.encrypted(),
            txnType: await ref.read(mfsServiceTypeStrValue).encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';

      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Mobile no', value: deletedBen.mobileNo ?? ''),
          NameValuePairModel(
              name: 'Nick name', value: deletedBen.nickName ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  Future<void> removeBeneficiary() async {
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
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await 'Remove Beneficiary'.encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: deletedBen.beneficiaryType,
        beneficiaryType: deletedBen.accountTypeId!,
        beneficiaryAccountNo: deletedBen.mobileNo ?? '',
        beneficiaryAccountNickName: deletedBen.nickName ??
            '', //mfsBeneficiaryList![position].nickName!,
        beneficiaryAccountName: deletedBen.nickName ?? '',
        beneficiaryMobileNo: deletedBen.mobileNo ?? '',
        beneficiaryEmailAddress: deletedBen.emailAddress ?? '',
        beneficiaryId: await deletedBen.beneficiaryId.toString().encrypted(),
        beneficiaryBankId: '',
        beneficiaryBankCode: '',
        beneficiaryDistrictId: '',
        beneficiaryBranchId: '',
        beneficiaryRoutingNo: '',
        beneficiaryIdentificationNo: '',
        beneficiaryServiceTypeId: deletedBen.accountTypeId!,
        beneficiaryStatus: '');

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                ref.read(mfsServiceTypeStrValue), 'Delete'))
            .future);
    AppHelper.hideLoader(loader);

    String msg = S.of(context).failed_process;
    if (response != null && response.globalResponse != null) {
      try {
        msg = await response.globalResponse!.executionMessage!.decrypted();
      } catch (_) {
        msg = response.globalResponse!.executionMessage ?? msg;
      }
    }

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
              backgroundColor: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white,
              title: const Text("Delete Beneficiary"),
              content: Text(msg),
              actions: [
                TextButton(
                  child: Text("OK",
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Colors.black)),
                  onPressed: () async {
                    Navigator.of(context).pop();
                    final data = getMfsSavedBeneficiaryList(context, "ALLMFS");

                    final dataList = await futureMfsBenList;
                    setState(() {
                      futureMfsBenList = data;
                      mfsBeneficiaryList = dataList;
                    });
                  },
                )
              ],
            ));

    // showDialog(
    //     context: context,
    //     builder: (context) => Padding(
    //           padding: MediaQuery.of(context).viewInsets,
    //           child: MFSResultDialog(msg: msg),
    //         ));
  }

  //void getfutureMfsBenList(BuildContext context) {}
  // MFS Selection Bottom Sheet
  Future<void> getfutureMfsBenList(BuildContext context) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    //final selectedRadio = ref.read(selectedAccountBenPositionInt);

    TransferTypeResponseDOM data = await ref.read(
        getTransferTypeListProvider(const Tuple4('MFS', '', '', '')).future);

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
                const BottomSheetTitle(titleString: 'Select MFS'),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => const Divider(
                            color: AppColor.lightGray,
                          ),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only(bottom: 44),
                      itemCount: data.data!.length + 1,
                      itemBuilder: (BuildContext context, int index) {
                        if (index == 0) {
                          return ListTile(
                            // leading: Image.network(
                            //   //upay_ic.svg rocket_ic
                            //   singleData
                            //       .image!,
                            //   width: 40,
                            //   height: 40,
                            // ),
                            trailing: Radio(
                                value: index,
                                groupValue: ref.watch(selectedMfsPostion),
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: const Text(
                              'All MFS',
                              style: textTitleGray14Bold,
                            ),
                            onTap: () async {
                              mfsBeneficiaryList = await futureMfsBenList;
                              filterMfsBeneficiaryUsing('0');
                              ref.read(selectedMfsPostion.notifier).state = -1;

                              ref.read(selectedMfsText.notifier).state =
                                  'Select MFS';
                              Navigator.pop(context);
                            },
                          );
                        } else {
                          //final beneficiary = mfsBeneficiaryList![index - 1];
                          TransferTypeResponseData singleData =
                              data.data![index - 1];
                          return ListTile(
                            leading: AppHelper.of(context)
                                .getNetworkImageWithSize(
                                    singleData.image ?? ''),
                            trailing: Radio(
                                value: index,
                                groupValue: ref.watch(selectedMfsPostion),
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.name ?? '',
                              style: textTitleGray14Bold.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            onTap: () async {
                              mfsBeneficiaryList = await futureMfsBenList;
                              filterMfsBeneficiaryUsing(
                                  singleData.id.toString());
                              ref.read(selectedMfsPostion.notifier).state =
                                  index;
                              ref.read(selectedMfsText.notifier).state =
                                  singleData.name!;
                              Navigator.pop(context);
                            },
                          );
                        }
                      }),
                ),
              ],
            );
          });
    } else {
      AppHelper.handleExecutionFailed(context, data.globalResponse);
    }
  }

  void filterMfsBeneficiaryUsing(String filterType) {
    List<MTBOtherAccountBeneficiaryResponseData> filterBenList = [];

    if (mfsBeneficiaryList != null && mfsBeneficiaryList!.isNotEmpty) {
      if (filterType == "0") {
        filterBenList.addAll(mfsBeneficiaryList!);
        setState(() {
          mfsBeneficiaryList = filterBenList;
        });
      } else {
        for (MTBOtherAccountBeneficiaryResponseData singleData
            in mfsBeneficiaryList!) {
          if (singleData.accountTypeId == filterType) {
            filterBenList.add(singleData);
            filterBenHasNoData = false;
          } else {
            filterBenHasNoData = true;
          }
          setState(() {
            mfsBeneficiaryList = filterBenList;
          });
        }
      }
    }
  }

  @override
  void onCancelOTP() {
    var idx = deletedItemIndex - 2;
    updatedItems.insert(idx, deletedBen);
    mfsBeneficiaryList = updatedItems;
    setState(() {});
  }

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    // TODO: implement onSubmitOTP
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    removeBeneficiary();
  }

  @override
  Future<void> resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    SendOTPRes? response = await ref
        .read(transferOTPProvider(ref.read(otpDataStateProvider)).future);
    AppHelper.hideLoader(loader);

    if (context.mounted) {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  @override
  void onMFSBenReload() {
    final data = getMfsSavedBeneficiaryList(context, "ALLMFS");

    setState(() async {
      futureMfsBenList = data;
      mfsBeneficiaryList = await futureMfsBenList;
    });
  }
}

class MFSResultDialog extends StatelessWidget {
  String msg;
  MFSDialaugeCallBack mfsDialaugeCallBack;
  MFSResultDialog(
      {super.key, required this.msg, required this.mfsDialaugeCallBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
          child: Wrap(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white, // Container background color
              borderRadius: BorderRadius.circular(8.0), // Set the corner radius
            ),
            child: Column(
              children: [
                Text(
                  msg, // "Successfully Switched to\nTransation Mode",
                  style: textTitle.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: minHeight,
                ),
                MiniButton(
                  text: S.of(context).back,
                  onPressed: () {
                    Navigator.of(context).pop();
                    mfsDialaugeCallBack.onMFSBenReload();
                  },
                ),
              ],
            ),
          )
        ],
      )),
    );
  }
}

mixin MFSDialaugeCallBack {
  void onMFSBenReload();
}
