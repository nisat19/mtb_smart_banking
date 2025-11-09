// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/route_argument.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class RequiredDocuments extends StatefulWidget {
  const RequiredDocuments({
    super.key,
  });

  @override
  State<RequiredDocuments> createState() => _RequiredDocumentsState();
}

class _RequiredDocumentsState extends State<RequiredDocuments> {
  List<ApplyItem> items = [
    ApplyItem(
        title:
            'Duly filled Account Opening Form (to be signed by the Applicant in front of Bank\'s Official)',
        description: '(if any)'),
    ApplyItem(
        title:
            'Two copies of recent Passport Size Photograph of the Account holder(s) attested by the introducer',
        description: '(if any)'),
    ApplyItem(
        title:
            'Copy of the Photo Identification Document (original to be presented for verification)',
        description: '(if any)'),
    ApplyItem(
        title:
            'Proof of Address document (original to be presented for verification): Electricity Bill / WASA Bill / Gas Bill / Telephone Bill / Current Rent or lease Agreement / Certificate of Employer / Holding Tax receipt from City Corporation or Municipality / TIN or BIN Certificate',
        description: '(if any)'),
  ];

  @override
  Widget build(BuildContext context) {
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
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).required_documents, false),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(S.of(context).keep_ready_documents,
                          style: textSemiLarge),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Divider(
                              color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                              thickness: 2,
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Divider(
                              color: Colors.redAccent.shade400,
                              thickness: 2,
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: minHeight,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: listItems(items, false),
                        ),
                      ),
                      SizedBox(
                        height: minHeight * 2,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              onPressed: () async {
                                Navigator.of(context).pop();
                              },
                              text: S.of(context).cancel,
                              isDefault: false,
                            ),
                          ),
                          Expanded(
                            child: CustomButton(
                              onPressed: () async {
                                Navigator.of(context).pushNamed('/Products',
                                    arguments: RouteArgument(id: 1));
                              },
                              text: S.of(context).next,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

List<Widget> listItems(List<ApplyItem> items, bool showDesc) {
  List<Widget> listItems = [];
  for (int i = 0; i < items.length; i++) {
    listItems.add(Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: FaIcon(
            FontAwesomeIcons.circleArrowRight,
            size: 12,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  items.elementAt(i).title,
                  style: textBody.copyWith(fontSize: 14),
                ),
                if (showDesc)
                  Text(
                    items.elementAt(i).description!,
                    style: textFaded.copyWith(fontSize: 9),
                  ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
  return listItems;
}
