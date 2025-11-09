import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info.dart';
import 'package:mtb_smart_banking/views/account_info/model/other_info_resp.dart';
import 'package:mtb_smart_banking/views/account_info/view_model/other_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final acCartNoText = StateProvider<String>((ref) => "");
final haveAccount = StateProvider<bool>((ref) => false);
final smsBankingNotifier = StateProvider<bool>((ref) => true);
final debitCardNotifier = StateProvider<bool>((ref) => false);
final selectedPurposeCode = StateProvider<String>((ref) => "0");
final selectedBranchCode = StateProvider<String>((ref) => "0");

class OtherFacilities extends ConsumerStatefulWidget {
  const OtherFacilities({
    super.key,
  });

  @override
  ConsumerState<OtherFacilities> createState() => _OtherFacilitiesState();
}

class _OtherFacilitiesState extends ConsumerState<OtherFacilities> {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  final acCartNoController = TextEditingController();

  int preferredAddress = 1;
  int step = 5;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initDataSet();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final purposeProvider = ref.watch(purposeListProvider);
    final branchProvider = ref.watch(branchListProvider);

    SizeConfig().init(context);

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
        appBar: getAppbar(context, step, true, ref),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                  child: Form(
                key: _formKey,
                onChanged: () => setState(() => _enableSubmit =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text(S.of(context).please_fill_in, style: textSemiLarge),
                      Text(S.of(context).account_related, style: textSemiLarge),
                      getTitleDivider(context, step),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).preffered_communication_address,
                              style: textMedium.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1,
                                      color: preferredAddress == 1
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primary
                                          : Colors.grey)),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(children: [
                                Expanded(
                                  child: Text(
                                    S.of(context).present_address,
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ),
                                Radio(
                                  value: 1,
                                  groupValue: preferredAddress,
                                  onChanged: (val) {
                                    setState(() {
                                      preferredAddress = val!;
                                    });
                                  },
                                ),
                              ]),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1,
                                      color: preferredAddress == 2
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primary
                                          : Colors.grey)),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(children: [
                                Expanded(
                                  child: Text(
                                    S.of(context).permanent_address,
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ),
                                Radio(
                                  value: 2,
                                  groupValue: preferredAddress,
                                  onChanged: (val) {
                                    setState(() {
                                      preferredAddress = val!;
                                    });
                                  },
                                ),
                              ]),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1,
                                      color: preferredAddress == 3
                                          ? Theme.of(context)
                                              .colorScheme
                                              .primary
                                          : Colors.grey)),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(children: [
                                Expanded(
                                  child: Text(
                                    S.of(context).office_address,
                                    style: textBody.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                  ),
                                ),
                                Radio(
                                  value: 3,
                                  groupValue: preferredAddress,
                                  onChanged: (val) {
                                    setState(() {
                                      preferredAddress = val!;
                                    });
                                  },
                                ),
                              ]),
                            ),
                            // SizedBox(
                            //   height: minHeight,
                            // ),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.end,
                            //   children: [
                            //     Expanded(child: Text(S.of(context).have_ac_card)),
                            //     Switch(
                            //       onChanged: (value) {
                            //         ref.read(haveAccount.notifier).state = value;
                            //       },
                            //       value: ref.watch(haveAccount),
                            //       activeColor: Theme.of(context).colorScheme.primary,
                            //       activeTrackColor: Theme.of(context).colorScheme.secondary,
                            //       inactiveThumbColor: Colors.grey,
                            //       inactiveTrackColor: Colors.blueGrey,
                            //     ),
                            //   ],
                            // ),
                            // if (ref.watch(haveAccount))
                            //   Wrap(
                            //     children: [
                            //       FormFieldStyle(
                            //         label: S.of(context).account_acrd,
                            //         hint: "",
                            //         onChanged: (value) {
                            //           ref.read(acCartNoText.notifier).state =
                            //               value;
                            //         },
                            //         controller: acCartNoController,
                            //         textInputType: TextInputType.number,
                            //         validator: (input) => input!.isEmpty
                            //             ? S.of(context).fieldShouldNotBeEmpty
                            //             : null,
                            //       ),
                            //       SizedBox(
                            //         height: minHeight,
                            //       ),
                            //     ],
                            //   ),
                            SizedBox(
                              height: minHeight,
                            ),
                            purposeProvider.when(data: (data) {
                              if (data.isNotEmpty) {
                                List<DropdownMenuItem<int>> items =
                                    purposeDropdownMenu(data);
                                int itemIndex = items.indexWhere((f) =>
                                    f.value ==
                                    int.parse(ref.read(selectedPurposeCode)));
                                return CustomSelector(
                                  labelText: S.of(context).purpose_account,
                                  selectedIndex:
                                      itemIndex != -1 ? itemIndex : 0,
                                  items: items,
                                  validator: (input) =>
                                      input == null || input == 0
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                  onChanged: (int? value) {
                                    String code =
                                        value.toString().padLeft(3, '0');
                                    ref
                                        .read(selectedPurposeCode.notifier)
                                        .state = code;
                                  },
                                );
                              } else {
                                return Text(S.of(context).failed_load_info);
                              }
                            }, error: (Object error, StackTrace stackTrace) {
                              return Text(S.of(context).failed_load_info);
                            }, loading: () {
                              return Center(
                                  child: Lottie.asset(
                                      "assets/json/ic_mtb_loader.json",
                                      height: 150.0));
                            }),
                            SizedBox(
                              height: minHeight,
                            ),
                            branchProvider.when(data: (data) {
                              if (data.isNotEmpty) {
                                List<DropdownMenuItem<int>> items =
                                    CommonWidget.of(context)
                                        .branchDropdownMenu(data);
                                int itemIndex = items.indexWhere((f) =>
                                    f.value ==
                                    int.parse(ref.read(selectedBranchCode)));
                                return CustomSelector(
                                  labelText: S.of(context).preferred_branch,
                                  selectedIndex:
                                      itemIndex != -1 ? itemIndex : 0,
                                  items: items,
                                  validator: (input) =>
                                      input == null || input == 0
                                          ? S.of(context).fieldShouldNotBeEmpty
                                          : null,
                                  onChanged: (int? value) {
                                    String code =
                                        value.toString().padLeft(3, '0');
                                    ref
                                        .read(selectedBranchCode.notifier)
                                        .state = code;
                                  },
                                );
                              } else {
                                return Text(S.of(context).failed_load_info);
                              }
                            }, error: (Object error, StackTrace stackTrace) {
                              return Text(S.of(context).failed_load_info);
                            }, loading: () {
                              return Center(
                                  child: Lottie.asset(
                                      "assets/json/ic_mtb_loader.json",
                                      height: 150.0));
                            }),
                            SizedBox(
                              height: minHeight,
                            ),
                            if (ref.read(productTypeState) != ProductType.CARD)
                              Wrap(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Expanded(
                                          child:
                                              Text(S.of(context).sms_banking)),
                                      Switch(
                                        onChanged: (value) {
                                          ref
                                              .read(smsBankingNotifier.notifier)
                                              .state = value;
                                        },
                                        value: ref.watch(smsBankingNotifier),
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        activeTrackColor: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        inactiveThumbColor: Colors.grey,
                                        inactiveTrackColor: Colors.blueGrey,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                  const Divider(color: Colors.grey),
                                  SizedBox(
                                    height: minHeight / 2,
                                  ),
                                ],
                              ),
                            if (ref.read(productTypeState) != ProductType.CARD)
                              Wrap(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Expanded(
                                          child:
                                              Text(S.of(context).debit_card)),
                                      Switch(
                                        onChanged: (value) {
                                          ref
                                              .read(debitCardNotifier.notifier)
                                              .state = value;
                                        },
                                        value: ref.watch(debitCardNotifier),
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        activeTrackColor: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        inactiveThumbColor: Colors.grey,
                                        inactiveTrackColor: Colors.blueGrey,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
            ),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: S.of(context).cancel,
                    isDefault: false,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onPressed: _enableSubmit ||
                            (ref.read(selectedPurposeCode) != "0" &&
                                ref.read(selectedBranchCode) != "0")
                        ? () async {
                            bool connectionStatus =
                                await ConnectionStatusSingleton.getInstance()
                                    .checkConnection();
                            if (connectionStatus) {
                              // ignore: use_build_context_synchronously
                              await submitFormData(context);
                            } else {
                              // ignore: use_build_context_synchronously
                              AppHelper.showSnackbar(
                                  // ignore: use_build_context_synchronously
                                  context,
                                  S.of(context).no_internet);
                            }
                          }
                        : null,
                    text: S.of(context).continue_text,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Future<void> submitFormData(BuildContext context) async {
    AppHelper.showLoader(context, loader);
    OtherInfoData data = OtherInfoData(
        stepperId: '$step',
        otherInfoModel: OtherInfo(
            officeAddress: '$preferredAddress',
            existingCustomerYN: 'N', //ref.read(haveAccount) ? 'Y' : 'N',
            existingAccount: "", // acCartNoController.text,
            purpose: ref.read(selectedPurposeCode),
            preferredBranch: ref.read(selectedBranchCode),
            cardType: '',
            drCardYN: ref.read(productTypeState) != ProductType.CARD
                ? ref.read(debitCardNotifier)
                    ? 'Y'
                    : 'N'
                : 'Y',
            estatementYN: 'N',
            smsBankingYN: ref.read(productTypeState) != ProductType.CARD
                ? ref.read(smsBankingNotifier)
                    ? 'Y'
                    : 'N'
                : 'Y',
            chequeBookYN: 'N',
            iBYN: 'N',
            communicationAddress: '$preferredAddress'));

    OtherInfoResp response = await ref.read(otherInfoProvider(data).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      if (response.data != null) {
        ref.read(othersInfoRespState.notifier).state = response;
      }

      // ignore: use_build_context_synchronously
      Navigator.of(context).pushNamed('/FatcaDeclaration');
    } else {
      // ignore: use_build_context_synchronously
      AppHelper.handleExecutionFailed(context, response.globalResponse!);
    }
  }

  @override
  void dispose() {
    acCartNoController.dispose();

    super.dispose();
  }

  void initDataSet() {
    PersonDetailsModel docRes = ref.read(personalInfoDataState);
    if (docRes.othersInfo != null) {
      acCartNoController.text =
          docRes.othersInfo!.existingAccount ?? ref.read(acCartNoText);

      ref.read(selectedPurposeCode.notifier).state =
          docRes.othersInfo!.purpose ?? ref.read(selectedPurposeCode);

      ref.read(selectedBranchCode.notifier).state =
          docRes.othersInfo!.preferredBranch ?? ref.read(selectedBranchCode);

      ref.read(haveAccount.notifier).state =
          docRes.othersInfo!.existingAccount != null &&
                  docRes.othersInfo!.existingAccount!.isNotEmpty
              ? true
              : false;
      preferredAddress = int.parse(docRes.othersInfo!.communicationAddress!);

      setState(() {});
    }
  }
}
