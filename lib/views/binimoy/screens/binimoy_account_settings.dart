/*
 * Created on Sun Jan 13 2025
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_default_account.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_set_default_account_req_response.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class BinimoyAccountSettingsScreen extends ConsumerStatefulWidget {
  Tuple3<String, String, String> services;
  BinimoyAccountSettingsScreen({super.key, required this.services});

  @override
  ConsumerState<BinimoyAccountSettingsScreen> createState() =>
      _BinimoyAccountSettingsScreen();
}

class _BinimoyAccountSettingsScreen
    extends ConsumerState<BinimoyAccountSettingsScreen> {
  String? selectedAccount;
  late OverlayEntry loader;
  String appSignature = '';
  String buttonSequence = '';
  int selectedAccountPosition = -1;
  String selectedDefaultAccNumber = '';
  BinimoyDefaultAccount? _account;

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

  Future<void> updateDefaultBinimoyAccount(
      String defaultAccountNo, String changeTypeStr) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();

    if (connectionStatus) {
      AppHelper.showLoader(context, loader);
      BinimoySetDefaultAccountResponse response = await ref.read(
        binimoySetDefaultAccountProvider(
          BinimoySetDefaultAccountRequest(
            accountNo: await defaultAccountNo.encrypted(),
            changeType: await changeTypeStr.encrypted(),
          ),
        ).future,
      );
      AppHelper.hideLoader(loader);
      if (response.globalResponse?.isValid ?? false) {
        updateAccountManually(response.accountNo!);
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Widget buildAccountRow(String label, String value, String buttonPosition) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).extension<CustomThemes>()?.listCardPrimary ??
                  Theme.of(context).colorScheme.primary,
              Theme.of(context).extension<CustomThemes>()?.listCardSecondary ??
                  Theme.of(context).colorScheme.secondary,
            ],
          ),
          border: Border.all(
              color:
                  Theme.of(context).extension<CustomThemes>()?.listCardBorder ??
                      Theme.of(context).colorScheme.primary,
              width: 1),
          borderRadius: const BorderRadius.all(Radius.circular(5))),
      child: ListTile(
        title: Text(
          label,
          style: textBody.copyWith(
              color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                  Theme.of(context).colorScheme.primary),
        ),
        subtitle: Text(
          value,
          style: textBody.copyWith(
              color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                  Theme.of(context).colorScheme.primary),
        ),
        trailing: ElevatedButton(
          onPressed: () {
            buttonSequence = buttonPosition;
            selectedAccountPosition = -1;
            _sourceAccountBottomSheet(
                context, SourceOrDestination.source.name.toUpperCase(), ref);
          },
          child: const Text('UPDATE'),
        ),
      ),
    );
  }

  void updateAccountManually(String updatedAccount) {
    BinimoyDefaultAccount defaultAccount = BinimoyDefaultAccount(
        defaultDrAc: updatedAccount,
        defaultCrAc: updatedAccount,
        defaultRtpAc: updatedAccount);

    setState(() {
      _account = defaultAccount;
    });
  }

  @override
  Widget build(BuildContext context) {
    final accountState = ref.watch(binimoyDefaultAccountProvider);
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
            extendedAppbar(
                context, S.of(context).binimoy_account_setting, false,
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                          "/AddBinimoyAccountSettingsScreen",
                          arguments: Tuple3(widget.services.item1,
                              widget.services.item2, "2"));
                    },
                    child: Text(
                      S.of(context).add_account,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerText ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ]),
            Expanded(
              child: accountState.when(
                data: (account) {
                  setState(() {
                    _account = account;
                  });

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildAccountRow(S.of(context).default_credit_ac,
                            _account?.defaultCrAc ?? S.of(context).n_a, '1'),
                        buildAccountRow(S.of(context).default_debit_ac,
                            _account?.defaultDrAc ?? S.of(context).n_a, '2'),
                        buildAccountRow(S.of(context).default_rtp_receiving_ac,
                            _account?.defaultRtpAc ?? S.of(context).n_a, '3'),
                      ],
                    ),
                  );
                },
                loading: () => Center(
                    child: Lottie.asset("assets/json/ic_mtb_loader.json",
                        height: 150.0)),
                error: (error, _) => Center(child: Text('Error: $error')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Source & Destination Account
  Future<void> _sourceAccountBottomSheet(
      context, String sourceType, WidgetRef ref) async {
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
    final selectedRadio = selectedAccountPosition;
    Tuple2<dynamic, String> data =
        await ref.read(mtbSourceAccountsProvider(sourceType).future);

    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BottomSheetTitle(titleString: S.of(context).select_account),
                  Flexible(
                    fit: FlexFit.loose,
                    child: ListView.separated(
                        separatorBuilder: (context, index) => const Divider(
                              color: AppColor.lightGray,
                            ),
                        shrinkWrap: true,
                        padding: const EdgeInsets.only(bottom: 44),
                        itemCount: data.item1.length,
                        itemBuilder: (BuildContext context, int index) {
                          AccountInfoData singleData = data.item1[index];
                          return ListTile(
                            leading: Image.asset(
                              'assets/png/ic_mtb_logo_red.png',
                              width: 48,
                            ),
                            trailing: Radio(
                                value: index,
                                groupValue: selectedRadio,
                                activeColor:
                                    Theme.of(context).colorScheme.primary,
                                hoverColor: AppColor.gray,
                                onChanged: null),
                            title: Text(
                              singleData.accountNo ?? '',
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            subtitle: Text(
                              singleData.accountProductName ?? '',
                              style: textSmall.copyWith(color: AppColor.gray),
                            ),
                            onTap: () {
                              selectedAccountPosition = index;
                              selectedDefaultAccNumber =
                                  singleData.accountNo ?? '';

                              if (buttonSequence == '1') {
                                updateDefaultBinimoyAccount(
                                    selectedDefaultAccNumber, '2');
                              } else if (buttonSequence == '2') {
                                updateDefaultBinimoyAccount(
                                    selectedDefaultAccNumber, '3');
                              } else if (buttonSequence == '3') {
                                updateDefaultBinimoyAccount(
                                    selectedDefaultAccNumber, '1');
                              }
                              Navigator.pop(context);
                            },
                          );
                        }),
                  ),
                ],
              ),
            );
          });
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }
}
