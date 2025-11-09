import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/beneficiary/screens/beneficiary_list.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/mtb_other_account_beneficiary_dom.dart';

class BinimoyBeneficiary extends ConsumerStatefulWidget {
  const BinimoyBeneficiary({super.key});

  @override
  ConsumerState<BinimoyBeneficiary> createState() => _BinimoyBeneficiaryState();
}

class _BinimoyBeneficiaryState extends ConsumerState<BinimoyBeneficiary>
    with BeneficiarySelectionCallback, CardFloattingButtonCallback {
  final floatingVisibility = StateProvider((ref) => true);
  @override
  Widget build(BuildContext context) {
    final buttonVisibility = ref.watch(floatingVisibility);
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
          opacity: buttonVisibility ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Visibility(
            visible: buttonVisibility,
            child: FloatingActionButton.extended(
              onPressed: () async {
                Navigator.of(context).pushNamed("/BinimoyAddBeneficiary");
              },
              label: const Text("Add Beneficiary"),
              backgroundColor: Theme.of(context).colorScheme.primary,
              icon: const Icon(FontAwesomeIcons.plus, size: 14),
              elevation: 1,
            ),
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, "Binimoy beneficiaries", false),
            Expanded(
              child: BeneficiaryList(
                callback: this,
                beneficiaryFor: "IDTP",
                cardFloattingButtonCallback: this,
                removalTag: "IDTP",
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onBeneficiaryRemove(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor) {}

  @override
  void onBeneficiarySelection(
      MTBOtherAccountBeneficiaryResponseData data, String beneficiaryFor) {}

  @override
  onFloattingButtonVisible(bool isVisible) {}
}
