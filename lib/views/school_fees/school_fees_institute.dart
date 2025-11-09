// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

final instituteIdEncState = StateProvider<String>((ref) => "");
final instituteInfoState =
    StateProvider<InstituteInfo>((ref) => InstituteInfo());

// ignore: must_be_immutable
class SchoolFeesInstitute extends ConsumerStatefulWidget {
  Tuple3<String, String, String> service;
  SchoolFeesInstitute({super.key, required this.service});

  @override
  ConsumerState<SchoolFeesInstitute> createState() =>
      _SchoolFeesInstituteState();
}

class _SchoolFeesInstituteState extends ConsumerState<SchoolFeesInstitute> {
  late OverlayEntry loader;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final instituesProvider =
        ref.watch(institueListProvider(widget.service.item1));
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
              extendedAppbar(context, widget.service.item2, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: instituesProvider.when(data: (data) {
                        if (data != null &&
                            data.globalResponse!.isValid! &&
                            data.data != null &&
                            data.data!.isNotEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.separated(
                                padding: EdgeInsets.zero,
                                itemCount: data.data!.length,
                                separatorBuilder:
                                    (BuildContext context, int index) {
                                  return CustomDivider(
                                    dividerColor: Colors.grey.shade300,
                                    horizontalPadding: 0,
                                    verticalPadding: 8.0,
                                  );
                                },
                                itemBuilder: (context, index) =>
                                    productCard(data.data!.elementAt(index))),
                          );
                        } else {
                          return AppHelper.of(context).emptyView();
                        }
                      }, error: (Object error, StackTrace stackTrace) {
                        return Center(child: Text(error.toString()));
                      }, loading: () {
                        return builderLoader(MediaQuery.of(context).size.height,
                            MediaQuery.of(context).size.width);
                      }),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget productCard(InstituteInfo info) {
    return InkWell(
      onTap: () async {
        if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
            context.mounted) {
          showCustomSnackBar(context, S.of(context).no_internet, isError: true);
          return;
        }
        ref.read(instituteIdEncState.notifier).state = info.id!;
        ref.read(instituteInfoState.notifier).state = info;

        // if (widget.service.item3 == "REGULAR") {
        //   Navigator.of(context).pushNamed('/SchoolFeesInvoice',
        //       arguments: Tuple2(widget.service.item1, widget.service.item2));
        // } else {
        //   Navigator.of(context).pushNamed('/DonationPayment', arguments: info);
        // }
        Navigator.of(context).pushNamed('/SchoolFeesInvoice',
            arguments: Tuple2(widget.service.item1, widget.service.item2));
      },
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                AppHelper.of(context).getNetworkImageWithSize(info.image ?? ''),
          ),
          Expanded(
            child: Text(
              info.instituteName!,
              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
            ),
          ),
           Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(FontAwesomeIcons.angleRight, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary),
          )
        ],
      ),
    );
  }
}

List<Widget> applyListItems(List<ApplyItem> items, bool showDesc,
    {double fontSize = 12}) {
  List<Widget> listItems = [];
  for (int i = 0; i < items.length; i++) {
    listItems.add(Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(8.0),
          child: FaIcon(
            FontAwesomeIcons.check,
            size: 9,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  items.elementAt(i).title,
                  textAlign: TextAlign.justify,
                  style: textBody.copyWith(fontSize: fontSize),
                ),
                if (showDesc && items.elementAt(i).description != null)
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

class ApplyItem {
  String title;
  String? description;
  ApplyItem({
    required this.title,
    this.description,
  });
}
