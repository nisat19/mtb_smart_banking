import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/dashboard/views/explore_mtb.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ExploreGuestView extends StatefulWidget {
  const ExploreGuestView({super.key});

  @override
  State<ExploreGuestView> createState() => _ExploreGuestViewState();
}

class _ExploreGuestViewState extends State<ExploreGuestView> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        try {
          await AppHelper.platform.invokeMethod('finishActivity', {'data': ''});
        } catch (e) {
          Navigator.of(context).pop();
        }
        return Future(() => false);
      },
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).explore_guest, false),
            const Expanded(child: ExploreMTB()),
          ],
        ),
      ),
    );
  }
}
