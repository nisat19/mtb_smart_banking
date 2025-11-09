/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/other_bank_one_time_transfer.dart';
import 'package:mtb_smart_banking/views/transfer/other_bank_save_beneficiary_transfer.dart';

// ignore: must_be_immutable
class OtherBankTransferScreen extends ConsumerStatefulWidget {
  String type;
  OtherBankTransferScreen({super.key, required this.type});

  @override
  ConsumerState<OtherBankTransferScreen> createState() =>
      _OtherMTBAccountCardTransferState();
}

class _OtherMTBAccountCardTransferState
    extends ConsumerState<OtherBankTransferScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late OverlayEntry loader;
  late TabController _tabController;
  final beneficiaryFABVisibility = StateProvider((ref) => true);

  @override
  void initState() {
    super.initState();
    //setInitData();
    // Add the observer to the widget's lifecycle
    WidgetsBinding.instance.addObserver(this);
    loader = AppHelper.overlayLoader(context);
    _tabController = TabController(length: 2, vsync: this);

    _tabController.animateTo(widget.type == 'FromOneTime' ? 0 : 1);
    _tabController.addListener(_handleTabSelection);
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

//handle tab switching
  void _handleTabSelection() {
    if (_tabController.indexIsChanging) {
      // ref.read(selectedTransferType.notifier).state = 'Select Transfer Type';
      // ref.read(selectTransferTypePosi.notifier).state = -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
              extendedAppbar(context, S.of(context).other_bank_transfer, false,
                  actions: [
                    IconButton(
                      icon:  Icon(
                        FontAwesomeIcons.userPlus,
                        size: 18, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.headerText ??
                                    Theme.of(context).colorScheme.primary,
                      ),
                      tooltip: 'Add Beneficiary',
                      onPressed: () async {
                        Navigator.of(context)
                            .pushNamed("/AddOtherBankAccountScreen");
                      },
                    ),
                  ]),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.bottomNavigationBarColor ??
                          Theme.of(context).colorScheme.primary,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TabBar(
                          padding: EdgeInsets.zero,
                          indicatorPadding: EdgeInsets.zero,
                          labelPadding: EdgeInsets.zero,
                          controller: _tabController,
                          tabs: const [
                            Tab(
                              height: 42,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text("Saved Beneficiary")),
                            ),
                            Tab(
                              height: 42,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text("One Time Transfer")),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: const [
                          OtherBankTransferFromSaveBeneficiary(),
                          OtherBankOneTimeTransfer(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
