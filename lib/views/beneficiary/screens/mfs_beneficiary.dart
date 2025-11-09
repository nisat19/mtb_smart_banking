import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/beneficiary_list.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

class MFSBeneficiary extends ConsumerStatefulWidget {
  const MFSBeneficiary({super.key});

  @override
  ConsumerState<MFSBeneficiary> createState() => _AccountBeneficiaryState();
}

class _AccountBeneficiaryState extends ConsumerState<MFSBeneficiary>
    with
        SingleTickerProviderStateMixin,
        BeneficiarySelectionCallback,
        CardFloattingButtonCallback {
  late OverlayEntry loader;

  int navCurrentIndex = 0;
  String appSignature = "";
  final floatingButtonVisibility = StateProvider((ref) => true);

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  onFloattingButtonVisible(bool isVisible) {
    ref.read(floatingButtonVisibility.notifier).state = isVisible;
  }

  @override
  Widget build(BuildContext context) {
    final floatingButtonVisibility = ref.watch(this.floatingButtonVisibility);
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
        floatingActionButton: AnimatedOpacity(
          opacity: floatingButtonVisibility ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Visibility(
            visible: floatingButtonVisibility,
            child: FloatingActionButton.extended(
              onPressed: () async {
                Navigator.of(context).pushNamed("/MfsBeneficiaryAddWidget");
              },
              label: const Text("Add Beneficiary"),
              backgroundColor: Theme.of(context).colorScheme.primary,
              icon: const Icon(
                Icons.add,
              ),
              elevation: 1,
            ),
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(
              context,
              "MFS ${S.of(context).list_beneficiary}",
              false,
            ),
            Expanded(
              child: BeneficiaryList(
                callback: this,
                beneficiaryFor: "ALLMFS",
                cardFloattingButtonCallback: this,
                removalTag: "ALLMFS",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomBarItem(String title,
      {bool isActive = false, VoidCallback? callback}) {
    return InkWell(
      onTap: callback,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(title,
                  style: textBody.copyWith(
                      color: isActive
                          ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextActive ??
                              Colors.white
                          : Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextInactive ??
                              Colors.grey,
                      fontWeight:
                          isActive ? FontWeight.bold : FontWeight.normal)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onBeneficiarySelection(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor) {
    switch (beneficiaryFor) {
      case "ALLMFS":
        {
          Navigator.of(context).pushNamed('/MFSTransferFromBenList');
          break;
        }
    }
  }

  @override
  void onBeneficiaryRemove(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor) {}
}
