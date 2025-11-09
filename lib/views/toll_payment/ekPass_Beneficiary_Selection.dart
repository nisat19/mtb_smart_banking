import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/toll_payment/ekPass_commons_widget.dart';
import 'package:mtb_smart_banking/views/toll_payment/view_model/ekPass_view_model.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

//Nadia Akbar Tumpa

late OverlayEntry loader;
final selectedBeneficiaryId = StateProvider<String>((ref) => '');
final selectedBenMobNo = StateProvider<String>((ref) => "");
final selectedBenNickName = StateProvider<String>((ref) => "");
final selectedBenImageUrl = StateProvider<String>((ref) => "");
final futureEkPassBenListProvider =
    StateProvider<List<MTBOtherAccountBeneficiaryResponseData>>((ref) => []);
late Future<List<MTBOtherAccountBeneficiaryResponseData>> futureEkPassBenList;

String appSignature = "";
int deletedItemIndex = 0;

bool filterBenHasNoData = false;

class EkpassBeneficiarySelection extends ConsumerStatefulWidget {
  const EkpassBeneficiarySelection({super.key});

  @override
  ConsumerState<EkpassBeneficiarySelection> createState() =>
      _EkpassBeneficiarySelectionState();
}

class _EkpassBeneficiarySelectionState
    extends ConsumerState<EkpassBeneficiarySelection>
    implements OTPInputWidgetCallback, MFSDialaugeCallBack {
  List<MTBOtherAccountBeneficiaryResponseData>? ekPassBeneficiaryList = [];
  MTBOtherAccountBeneficiaryResponseData deletedBen =
      MTBOtherAccountBeneficiaryResponseData();
  String searchQuery = "";
  List<MTBOtherAccountBeneficiaryResponseData> updatedItems = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (Platform.isAndroid) {
      getSignature();
    }

    futureEkPassBenList = getEkPassSavedBeneficiaryList(context, "EKPASS");
  }

  Future<List<MTBOtherAccountBeneficiaryResponseData>>
      getEkPassSavedBeneficiaryList(context, String beneficiaryFor) async {
    List<MTBOtherAccountBeneficiaryResponseData> benList = [];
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

    Tuple2<dynamic, String> data = await ref.watch(
        ekPassSavedBenProvider(beneficiaryFor).future); //ekPassSavedBenProvider
    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
      benList = data.item1;
      setState(() {
        ekPassBeneficiaryList = data.item1;
      });
      ref.read(futureEkPassBenListProvider.notifier).state =
          ekPassBeneficiaryList!;
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
    return benList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ekPass Beneficiary'),
        actions: <Widget>[
          TextButton.icon(
            icon: Icon(Icons.add,
                size:
                    20, // Set the width of the icon // Set the height of the icon
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.primaryAltarColor ??
                    Theme.of(context).colorScheme.primary),
            label: const Text('ADD     '),
            onPressed: () {
              // Handle the + Add button action
              /*ref.read(mfsNameStrValue.notifier).state = '';
              ref.read(selectedBenNickName.notifier).state = '';
              ref.read(selectedBenMobNo.notifier).state = '';
              ref.read(selectedMfsText.notifier).state = '';
              ref.read(transactionType.notifier).state = '';
              ref.read(mfsNameStr.notifier).state = '';
              ref.read(mfsTypeIdInt.notifier).state = 0;
              ref.read(mfsPurposeStr.notifier).state = '';
              ref.read(mfsPurposeId.notifier).state = 0; */
              Navigator.of(context)
                  .pushNamed('/AddVehicleWidget', arguments: false)
                  .then((value) async {
                // ref.read(selectedMfsPostion.notifier).state = -1;
                final futureData =
                    getEkPassSavedBeneficiaryList(context, "EKPASS");
                final data = await futureData;

                setState(() {
                  ekPassBeneficiaryList = data;
                  futureEkPassBenList = futureData;
                });
              });
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
      body: beneficaryListGenerator(),
    );
  }

  Widget beneficaryListGenerator() {
    // Filter the list based on the search query
    final filteredList = ekPassBeneficiaryList!
        .where((item) =>
            item.nickName!.toLowerCase().contains(searchQuery.toLowerCase()) ||
            item.beneficiaryAccountNo!.contains(searchQuery))
        .toList();

    int itemCount = 0;

    if (filterBenHasNoData == true) {
      itemCount = 2;
    }
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: (ekPassBeneficiaryList!.isEmpty)
          ? itemCount
          : ekPassBeneficiaryList!.length +
              1, //ekPassBeneficiaryList!.length + 2, // Adding 2 for the header & search bar

      itemBuilder: (context, index) {
        if (index == 0) {
          // Return the search bar for the second item
          return Padding(
            padding: const EdgeInsets.only(
                left: 16, right: 16), //EdgeInsets.symmetric(horizontal: 8.0),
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
        } /*else if (index == 1) {
          // Return the header widget for the first item
          return Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Flexible(
                  child: Text(
                    'Please swipe to left from right to delete',
                    style: TextStyle(color: Colors.purple, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  icon:  Icon(Icons.filter_alt_outlined),
                  color: Theme.of(context).colorScheme.primary,
                  onPressed: () {
                   // getfutureEkPassBenList(context);
                  },
                ),
              ],
            ),
          );
        } */
        else {
          // Ensure the index is within bounds
          if (index - 1 >= filteredList.length) return const SizedBox.shrink();
          // Return the list items
          final beneficiary = filteredList[index - 1];
          //ekPassBeneficiaryList![index - 1]; // Adjust index for list item
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: ListTile(
              // leading: ElevatedButton(
              //   onPressed: () {
              //     // Handle button press here
              //   },
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: Theme.of(context).colorScheme.primary, // Set button background color
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(8.0),
              //     ),
              //   ),
              //   child: Text(
              //     'Auto Debit', // The text you want to display on the button
              //     style: TextStyle(color: Colors.white),
              //   ),
              // ),
              title: Text(beneficiary.nickName!, style: textTitle),
              subtitle: Text(beneficiary.beneficiaryAccountNo!),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () {
                      // Navigator.of(context).pushNamed('/EkPassWalletTransfer');
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side: BorderSide(
                            color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    child: const Text('Auto Debit'),
                  ),
                  const SizedBox(width: 8), // Space between buttons
                  TextButton(
                    onPressed: () {
                      ref.read(selectedEkPassBenText.notifier).state =
                          beneficiary.nickName!;
                      ref.read(selectedEkPassPostion.notifier).state =
                          index - 1; //selectedEkPassBenId

                      ref.read(selectedEkPassBenId.notifier).state =
                          beneficiary.beneficiaryId!.toString();
                      print(
                          'nadia ben id is: ${ref.read(selectedEkPassBenId)}');

                      Navigator.of(context).pushNamed('/EkPassWalletTransfer');
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                        side: BorderSide(
                            color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    child: const Text('Transfer'),
                  ),
                ],
              ),
            ),
          );
        }
      },
    );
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
        oTPReferenceCode: await "".encrypted(),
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
      if (context.mounted) {
        showCustomSnackBar(
            context,
            (await response?.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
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
            '', //ekPassBeneficiaryList![position].nickName!,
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
      msg = await response.globalResponse!.executionMessage!.decrypted();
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
                CupertinoDialogAction(
                  isDefaultAction: true,
                  child: const Text("OK"),
                  onPressed: () async {
                    Navigator.of(context).pop();
                    final data =
                        getEkPassSavedBeneficiaryList(context, "EKPASS");

                    final dataList = await futureEkPassBenList;
                    setState(() {
                      futureEkPassBenList = data;
                      ekPassBeneficiaryList = dataList;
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

  //void getfutureEkPassBenList(BuildContext context) {}
  // MFS Selection Bottom Sheet
  /* Future<void> getfutureEkPassBenList(BuildContext context) async {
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

    TransferTypeResponseDOM data = await ref.read(mfListProvider('MFS').future);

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
                                activeColor: Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              'All MFS',
                              style: textTitleGray14Bold,
                            ),
                            onTap: () async {
                              ekPassBeneficiaryList = await futureEkPassBenList;
                              filterMfsBeneficiaryUsing('0');
                              ref.read(selectedMfsPostion.notifier).state = -1;

                              ref.read(selectedMfsText.notifier).state =
                                  'Select MFS';
                              Navigator.pop(context);
                            },
                          );
                        } else {
                          //final beneficiary = ekPassBeneficiaryList![index - 1];
                          TransferTypeResponseData singleData =
                              data.data![index - 1];
                          return ListTile(
                            leading: Image.network(
                              //upay_ic.svg rocket_ic
                              singleData.image!,
                              width: 40,
                              height: 40,
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: ref.watch(selectedMfsPostion),
                                activeColor: Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.name ?? '',
                              style: textTitleGray14Bold,
                            ),
                            onTap: () async {
                              ekPassBeneficiaryList = await futureEkPassBenList;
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
      showCustomSnackBar(context, data.globalResponse!.executionMessage!,
          isError: true);
    }
  } */

  void filterMfsBeneficiaryUsing(String filterType) {
    List<MTBOtherAccountBeneficiaryResponseData> filterBenList = [];

    if (ekPassBeneficiaryList != null && ekPassBeneficiaryList!.isNotEmpty) {
      if (filterType == "0") {
        filterBenList.addAll(ekPassBeneficiaryList!);
        setState(() {
          ekPassBeneficiaryList = filterBenList;
        });
      } else {
        for (MTBOtherAccountBeneficiaryResponseData singleData
            in ekPassBeneficiaryList!) {
          if (singleData.accountTypeId == filterType) {
            filterBenList.add(singleData);
            filterBenHasNoData = false;
          } else {
            filterBenHasNoData = true;
          }
          setState(() {
            ekPassBeneficiaryList = filterBenList;
          });
        }
      }
    }
  }

  @override
  void onCancelOTP() {
    var idx = deletedItemIndex - 2;
    updatedItems.insert(idx, deletedBen);
    ekPassBeneficiaryList = updatedItems; // Adjust index for removal
    ref.read(futureEkPassBenListProvider.notifier).state = updatedItems;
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
  void resendOtp(ResendCallback callback) {
    // TODO: implement resendOtp
  }

  @override
  void onMFSBenReload() {
    final data = getEkPassSavedBeneficiaryList(context, "EKPASS");

    setState(() async {
      futureEkPassBenList = data;
      ekPassBeneficiaryList = await futureEkPassBenList;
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
