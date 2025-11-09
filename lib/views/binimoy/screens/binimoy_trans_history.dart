import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/binimoy_history_item.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class BinimoyTransHistory extends ConsumerStatefulWidget {
  const BinimoyTransHistory({super.key});

  @override
  ConsumerState<BinimoyTransHistory> createState() =>
      _BinimoyTransHistoryState();
}

class _BinimoyTransHistoryState extends ConsumerState<BinimoyTransHistory>
    with SingleTickerProviderStateMixin {
  late OverlayEntry loader;

  int navCurrentIndex = 0;
  late TabController _tabController;
  String appSignature = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {
        navCurrentIndex = _tabController.index;
      });
    });
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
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
        bottomNavigationBar: BottomAppBar(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 60,
          color: Theme.of(context)
                  .extension<CustomThemes>()
                  ?.bottomNavigationBarColor ??
              Theme.of(context).colorScheme.primary,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                bottomBarItem(
                  context,
                  'Direct Pay',
                  null,
                  callback: () {
                    setState(() {
                      navCurrentIndex = 0;
                    });
                    _tabController.index = 0;
                  },
                  isActive: navCurrentIndex == 0,
                ),
                bottomBarItem(
                  context,
                  'RTP Sent',
                  null,
                  callback: () {
                    setState(() {
                      navCurrentIndex = 1;
                    });
                    _tabController.index = 1;
                  },
                  isActive: navCurrentIndex == 1,
                ),
                bottomBarItem(
                  context,
                  'RTP Received',
                  null,
                  callback: () {
                    setState(() {
                      navCurrentIndex = 2;
                    });
                    _tabController.index = 2;
                  },
                  isActive: navCurrentIndex == 2,
                ),
              ]),
        ),
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).binimoy_history, false),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  BinimoyHistoryItem(
                    type: "IDTPDirectPay",
                  ),
                  BinimoyHistoryItem(
                    type: "IDTPRTPSent",
                  ),
                  BinimoyHistoryItem(
                    type: "IDTPRTPReceived",
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
