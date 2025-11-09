import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/binimoy/screens/addnew_idtp.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class DashboardCommon {
  final WidgetRef ref;
  OnMenuSelectionCallback? callback;
  static DashboardCommon of(WidgetRef ref, OnMenuSelectionCallback? callback) {
    return DashboardCommon._(ref, callback);
  }

  DashboardCommon._(this.ref, this.callback);

  Future<void> actionTrigger(
      BuildContext context, DashboardItem data, bool needPop) async {
    if (needPop) {
      Navigator.of(context).pop();
    }
    if (data.items != null && data.items!.isNotEmpty) {
      _showModalBottomSheet(context, data.name, data);
    } else if (data.serviceType == "INAPP_BROWSE") {
      Navigator.of(context).pushNamed("/MicrositeContent",
          arguments:
              Tuple3(MicroContentRespData(url: data.route), "", data.name));
    } else if (data.serviceType == "EXTERNAL") {
      if (data.contentName != null && data.contentName == "eLoan") {
        var result = await AppHelper.platform
            .invokeMethod('checkCameraPermission', {'data': ''});
        if (result) {
          String formattedNumber = formatMobileNumber(
              ref.read(userProfileResultState).mobileNo ?? "");
          // AppHelper.launchURL('${data.route}$formattedNumber');
          Navigator.of(context).pushNamed("/MicrositeContent",
              arguments: Tuple3(
                  MicroContentRespData(url: '${data.route}$formattedNumber'),
                  "MTB Loan",
                  "MTB Loan"));
        } else {
          showCustomSnackBar(context, 'Need camera permission to proceed',
              isError: true);
        }
      }
      if (data.contentName != null && data.contentName == "faq") {
        //https://mbank.mutualtrustbank.com/IBAPP/html/faq.html
        //https://mbank.mutualtrustbank.com/IBAPP/html/faq_blacktheme.html
        String url =
            "https://mbank.mutualtrustbank.com/IBAPP/html/'${Theme.of(context).extension<CustomThemes>()?.themeData == ThemeData.dark() ? 'faq_blacktheme' : 'faq_blacktheme'}'.html";
            print('nadia url data is: \(url)');
        Navigator.of(context).pushNamed(url);
      } else {
        AppHelper.launchURL(data.route);
      }
    } else if (data.serviceType == "FEEDBACK") {
      // BetterFeedback.of(context).show((UserFeedback feedback) {
      //   // feedback.screenshot
      // });
    } else if (data.serviceType == "ACTION_NATIVE") {
      try {
        await AppHelper.platform.invokeMethod(data.contentName, {'data': ''});
      } catch (e) {
        showCustomSnackBar(context, S.of(context).unable_to_open_page,
            isError: true);
      }
    } else if (data.route.isNotEmpty) {
      data.contentName != null
          ? Navigator.of(context)
              .pushNamed(data.route, arguments: data.contentName)
          : Navigator.of(context).pushNamed(data.route);
    } else if (data.serviceType == "BINIMOY") {
      OverlayEntry loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
      BinimoyUserExistResp response =
          await ref.read(binimoyUserCheckProvider.future);
      AppHelper.hideLoader(loader);

      if (response.globalResponse!.isValid! && response.data != null) {
        if ((response.data!.isDeviceRegisterd ?? false) &&
            response.data!.binimoyVid != null &&
            response.data!.binimoyMobileNo != null) {
          Navigator.of(context).pushNamed('/BinimoyMenu',
              arguments: Tuple3(response.data!.binimoyVid!,
                  response.data!.binimoyMobileNo!, "2"));
        } else {
          if (response.data!.binimoyVid != null &&
              response.data!.binimoyMobileNo != null) {
            Navigator.of(context).pushNamed("/BinimoyRegisterDeviceScreen",
                arguments: Tuple3(response.data!.binimoyVid!,
                    response.data!.binimoyMobileNo!, "2"));
          } else {
            showCustomSnackBar(
              context,
              await response.globalResponse!.executionMessage?.decrypted() ??
                  S.of(context).failed_load_info,
            );
          }
        }
      } else {
        if (response.data != null &&
            !(response.data!.isDeviceRegisterd ?? false) &&
            response.data!.binimoyVid!.isNotEmpty &&
            response.data!.binimoyMobileNo!.isNotEmpty) {
          Navigator.of(context).pushNamed("/BinimoyRegisterDeviceScreen",
              arguments: Tuple3(response.data!.binimoyVid!,
                  response.data!.binimoyMobileNo!, "2"));
        } else {
          showDialog(
              context: context,
              builder: (context) => Padding(
                    padding: MediaQuery.of(context).viewInsets,
                    child: const AddnewIdtp(),
                  ));
        }
      }
    } else if (callback != null) {
      callback!.onMenuSelected(data.serviceType);
    } else {
      showCustomSnackBar(context, S.of(context).stay_tuned);
    }
  }

  Widget dashboardItem(BuildContext context, DashboardItemFormat item,
      {isHeader = false}) {
    List<Widget> data = [];
    for (var element in item.data) {
      data.add(dashboardItemView(context, element, isHeader, false));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (!isHeader)
          Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: widgetTitleBold(context, item.title),
              ),
              SizedBox(
                height: minHeight / 2,
              ),
            ],
          ),
        if (item.data.isNotEmpty)
          Wrap(crossAxisAlignment: WrapCrossAlignment.start, children: data)

        // GridView.builder(
        //     padding: EdgeInsets.zero,
        //     physics: const NeverScrollableScrollPhysics(), //kill scrollable
        //     shrinkWrap: true,
        //     itemCount: item.data.length,
        //     gridDelegate: AppHelper.of(context).gridViewDelegate(),
        //     itemBuilder: (BuildContext context, int index) {
        //       DashboardItem data = item.data[index];
        //       return dashboardItemView(context, data);
        //     }),
      ],
    );
  }

  Widget dashboardBottomSheetItem(BuildContext context, DashboardItem item,
      {isHeader = false, hasBottomPadding = false}) {
    List<Widget> data = [];
    for (var element in item.items!) {
      data.add(dashboardItemView(
          context,
          DashboardItem(
              image: element.image ?? "",
              name: element.name ?? "",
              route: element.serviceUrl ?? "",
              serviceType: element.serviceType ?? "",
              iconData: element.iconData,
              contentName: element.contentName),
          isHeader,
          true));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (!isHeader)
          Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: widgetTitleBold(context, item.name),
              ),
              SizedBox(
                height: minHeight / 2,
              ),
            ],
          ),
        if (item.items!.isNotEmpty)
          Wrap(crossAxisAlignment: WrapCrossAlignment.start, children: data),

        if (hasBottomPadding)
          const SizedBox(
            height: 40,
          )
        // GridView.builder(
        //     padding: EdgeInsets.zero,
        //     physics: const NeverScrollableScrollPhysics(), //kill scrollable
        //     shrinkWrap: true,
        //     itemCount: item.data.length,
        //     gridDelegate: AppHelper.of(context).gridViewDelegate(),
        //     itemBuilder: (BuildContext context, int index) {
        //       DashboardItem data = item.data[index];
        //       return dashboardItemView(context, data);
        //     }),
      ],
    );
  }

  Widget dashboardItemView(
      BuildContext context, DashboardItem data, bool isHeader, bool needPop) {
    Size scrSize = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
      child: InkWell(
        onTap: data.name.isEmpty
            ? null
            : () async {
                await actionTrigger(context, data, needPop);
              },
        child: Container(
          width: scrSize.width / (scrSize.width <= 500 ? 3.5 : 4.5),
          padding: const EdgeInsets.all(4.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              data.iconData != null
                  ? Container(
                      height: MediaQuery.of(context).size.height * 0.055,
                      width: MediaQuery.of(context).size.height * 0.055,
                      decoration: BoxDecoration(
                        gradient: isHeader
                            ? LinearGradient(colors: [
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.headerIconBackground ??
                                    Theme.of(context).colorScheme.primary,
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.headerIconBackground ??
                                    Theme.of(context).colorScheme.primary
                              ])
                            : LinearGradient(colors: [
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.dashboardIconBackgroundPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.dashboardIconBackgroundSecondary ??
                                    Theme.of(context).colorScheme.primary
                              ]),
                        shape: BoxShape.circle,
                      ),
                      // padding: const EdgeInsets.all(13),
                      child: Center(
                        child: Icon(
                          data.iconData,
                          size: 25,
                          color: isHeader
                              ? Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerIcon ??
                                  Theme.of(context).colorScheme.primary
                              : Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.dashboardIcon ??
                                  Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    )
                  : data.image.isNotEmpty
                      ? Container(
                          height: MediaQuery.of(context).size.height * 0.055,
                          width: MediaQuery.of(context).size.height * 0.055,
                          decoration: BoxDecoration(
                            gradient: isHeader
                                ? LinearGradient(colors: [
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.headerIconBackground ??
                                        Theme.of(context).colorScheme.primary,
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.headerIconBackground ??
                                        Theme.of(context).colorScheme.primary
                                  ])
                                : LinearGradient(colors: [
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.dashboardIconBackgroundPrimary ??
                                        Theme.of(context).colorScheme.primary,
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.dashboardIconBackgroundSecondary ??
                                        Theme.of(context).colorScheme.primary
                                  ]),
                            border: Border.all(
                                color: isHeader
                                    ? (Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary)
                                        .withOpacity(0.1)
                                    : Colors.transparent),
                            shape: BoxShape.circle,
                          ),
                          // padding: const EdgeInsets.all(4),
                          child: Center(
                            child: SvgPicture.asset(
                              data.image,
                              // fit: BoxFit.scaleDown,
                              color: isHeader
                                  ? Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.headerIcon ??
                                      Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.dashboardIcon ??
                                      Theme.of(context).colorScheme.primary,
                            ),
                          ))
                      : Container(),
              const SizedBox(
                height: 4,
              ),
              Text(
                data.name,
                textAlign: TextAlign.center,
                style: textSmall.copyWith(
                    color: isHeader
                        ? Theme.of(context)
                                .extension<CustomThemes>()
                                ?.headerText ??
                            Colors.white
                        : Theme.of(context)
                                .extension<CustomThemes>()
                                ?.dashboardText ??
                            Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                    fontSize: 13,
                    fontWeight: isHeader ? FontWeight.bold : FontWeight.normal),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showModalBottomSheet(
      BuildContext context, String title, DashboardItem data) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return Wrap(
            children: [
              Container(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor ??
                      Theme.of(context).colorScheme.primary,
                  child: dashboardBottomSheetItem(context, data,
                      hasBottomPadding: true)),
              const SizedBox(
                height: 140,
              )
            ],
          );
        });
  }
}

void _show2ndBottomSheet(
    BuildContext context, String title, List<DashboardItem> snapshot,
    {String? contentName}) {
  showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return Card(
          elevation: 0,
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 10.0, right: 16.0),
            child: ListView(
              shrinkWrap: true,
              children: [
                widgetTitleBold(context, title),
                GridView.builder(
                  physics:
                      const NeverScrollableScrollPhysics(), //kill scrollable
                  shrinkWrap: true,
                  itemCount: snapshot.length,
                  gridDelegate: AppHelper.of(context).gridViewDelegate(),
                  itemBuilder: (BuildContext context, int index) {
                    var data = snapshot[index];
                    return InkWell(
                      onTap: () {
                        // if (data.serviceType == "EXTERNAL") {

                        //                           } else {
                        contentName != null
                            ? Navigator.of(context).popAndPushNamed(data.route,
                                arguments: contentName)
                            : Navigator.of(context).popAndPushNamed(data.route);
                        // }
                      },
                      child: Card(
                        elevation: 0.0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            data.iconData != null
                                ? Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(0.05),
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(13),
                                    child: Icon(
                                      data.iconData,
                                      size: 22,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  )
                                : Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(0.05),
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(8),
                                    child: SvgPicture.asset(
                                      data.image,
                                      height: 33,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    )),
                            Container(
                              margin: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                data.name,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                style: textSmall.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(
                  height: 100,
                )
              ],
            ),
          ),
        );
      });
}
