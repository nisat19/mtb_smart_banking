/*
 * Created on Sun Jan 14 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_add_account.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/source_account_selection_widget.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

final selectedAccountPurposesProvider =
    StateProvider<List<String>>((ref) => []);

class AddBinimoyAccountSettingsScreen extends ConsumerStatefulWidget {
  Tuple3<String, String, String> services;
  AddBinimoyAccountSettingsScreen({super.key, required this.services});

  @override
  ConsumerState<AddBinimoyAccountSettingsScreen> createState() =>
      _AddBinimoyAccountSettingsScreen();
}

class _AddBinimoyAccountSettingsScreen
    extends ConsumerState<AddBinimoyAccountSettingsScreen>
    implements AccountSelectionCallback, BinimoyRegistrationCallBack {
  String? selectedAccount;
  late OverlayEntry loader;
  String appSignature = '';
  var sourceType = '';
  var sourceAccCardNo = '';
  var sourceAvailableBalance = '';
  TextEditingController aliasController = TextEditingController();
  List<String> accountPurposes = [
    'As Debit Account',
    'As Credit Account',
    'As Receiving RTP Account'
  ];
  List<bool> selectedPurposes = [false, false, false];
  String idptRegValue = '';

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

  List<String> getSelectedPurposes() {
    List<String> selected = [];
    for (int i = 0; i < selectedPurposes.length; i++) {
      if (selectedPurposes[i]) {
        selected.add(accountPurposes[i]);
      }
    }
    return selected;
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
            extendedAppbar(context, S.of(context).add_account_settings, false),
            Expanded(
              child: Column(
                children: [
                  // Wrap this Column with Flexible
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SourceAccountSelectionWidget(
                              accountSelectionCallback: this,
                              sourceOrDestination: SourceOrDestination.source),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: FormFieldStyle(
                                    controller: aliasController,
                                    label: S
                                        .of(context)
                                        .set_alias_for_this_account,
                                    hint: "___ ___ ____",
                                    textInputType: TextInputType.name,
                                  ),
                                ),
                                SizedBox(height: minHeight),
                                Text(
                                  S
                                      .of(context)
                                      .select_account_purpose_multiple_allowed,
                                  style: textBody.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Column(
                                  children: List.generate(
                                      accountPurposes.length, (index) {
                                    final purpose = accountPurposes[index];
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Checkbox(
                                          value: selectedPurposes[index],
                                          onChanged: (bool? value) {
                                            setState(() {
                                              selectedPurposes[index] = value!;
                                            });
                                          },
                                        ),
                                        const SizedBox(
                                            width:
                                                8), // Spacing between checkbox and text
                                        Text(
                                          purpose,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    onPressed: () {
                      if (sourceAccCardNo.isEmpty) {
                        if (context.mounted) {
                          showCustomSnackBar(
                              context, S.of(context).select_source_acc_card,
                              isWarning: true);
                        }
                        return;
                      }
                      if (aliasController.text.isEmpty) {
                        if (context.mounted) {
                          showCustomSnackBar(
                              context, S.of(context).please_enter_alias,
                              isWarning: true);
                        }
                        return;
                      }
                      if (!selectedPurposes[0] &&
                          !selectedPurposes[1] &&
                          !selectedPurposes[2]) {
                        if (context.mounted) {
                          showCustomSnackBar(
                              context, S.of(context).select_account_purpose,
                              isWarning: true);
                        }
                        return;
                      }

                      binimoyPinSetup();
                    },
                    text: S.of(context).add_account,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> binimoyPinSetup() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      if (sourceAccCardNo.isEmpty) {
        showCustomSnackBar(context, S.of(context).select_account,
            isWarning: true);
        return;
      }
      determinePosition().then((value) {
        String latitude = value.latitude.toStringAsFixed(6);
        String longitude = value.longitude.toStringAsFixed(6);

        getBinimoyWebSDKResource(context, loader, ref, widget.services.item1,
            widget.services.item2, latitude, longitude, "", "", "1", this,
            needPop: false);
      }).catchError((error) {
        showDialog(
            context: context,
            builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Text(
                                error,
                                style: textSemiMediumBold.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Row(
                              children: [
                                const Spacer(),
                                Expanded(
                                  flex: 3,
                                  child: MiniButton(
                                    text: S.of(context).close,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                                const Spacer(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
      });
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void onAccountSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, String selectedAccAmount, int index) {
    // TODO: implement onAccountSelect
    sourceType = sourceOrDestination.name;
    sourceAccCardNo = selectedAccdNumber;
    sourceAvailableBalance = selectedAccAmount;
  }

  Future<void> addBinimoyAccount() async {
    //tumpa
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      if (sourceAccCardNo.isEmpty) {
        if (context.mounted) {
          showCustomSnackBar(context, S.of(context).select_source_acc_card,
              isWarning: true);
        }
        return;
      }

      String asCrAc = '0';
      String asDrAc = '0';
      String asDefaultAc = '0';
      if (selectedPurposes[0] == true) {
        asDrAc = '1';
      } else if (selectedPurposes[1] == true) {
        asCrAc = '1';
      } else if (selectedPurposes[2] == true) {
        asDefaultAc = '1';
      }

      AppHelper.showLoader(context, loader);

      GlobalResponse response = await ref.read(binimoyAddAccountProvider(
              BinimoyAddAccount(
                  accountNo: await sourceAccCardNo.encrypted(),
                  deviceID: await idptRegValue.encrypted(),
                  isFIDefaultDebitAccount: await asDrAc.encrypted(),
                  isGlobalDefaultCreditAccount: await asCrAc.encrypted(),
                  isGlobalDefaultRTPAccount: await asDefaultAc.encrypted()))
          .future);
      AppHelper.hideLoader(loader);
      if (response.isValid!) {
        final data = SuccessFailedDom(
            isSuccess: true,
            title: 'Binimoy account added successfully',
            message: '',
            buttonType: ButtonType.home);
        Navigator.of(context)
            .popAndPushNamed('/CommonSuccessFailedScreen', arguments: data);
      } else {
        showCustomSnackBar(context, response.executionMessage ?? '');
      }
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void setRegistrationValue(String value, String senderVid, bool isValid) {
    idptRegValue = value;
    if (isValid) {
      addBinimoyAccount();
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }
}
