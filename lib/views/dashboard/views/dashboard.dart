// ignore_for_file: use_build_context_synchronously

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/auth/model/login_model.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_content.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_services.dart';
import 'package:mtb_smart_banking/views/dashboard/views/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/profile/screens/profile_setting.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class DashboardView extends ConsumerStatefulWidget {
  const DashboardView({super.key});

  @override
  ConsumerState<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends ConsumerState<DashboardView>
    with SingleTickerProviderStateMixin {
  late OverlayEntry loader;
  bool scrollTop = false;
  int navCurrentIndex = 0;
  late TabController _tabController;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      initializeData();
    });

    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        navCurrentIndex = _tabController.index;
      });
    });
    super.initState();
  }

  Future<void> initializeData() async {
    // AppHelper.showLoader(context, loader);
    final response = await ref.watch(accountSummaryProvider('').future);
    // final userProfileResult = await ref.watch(userProfileResultProvider.future);
    // AppHelper.hideLoader(loader);

    if (response.isNotEmpty) {
      ref.read(accountDataProvider.notifier).state = response;
    }

    showStatusDialog(ref.read(userProfileResultState));
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  Future<void> logout(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          title: Text(
            'Are you sure?',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          content: Text(
            'Would you like to logout?',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                S.of(context).no,
                style: textBody.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            TextButton(
              child: Text(
                S.of(context).yes,
                style: textBody.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
              onPressed: () async {
                AppHelper.showLoader(context, loader);
                await ref.read(signOutProvider.future);
                AppHelper.hideLoader(loader);
                AppHelper.of(context).sesstionExpired(ref);
              },
            )
          ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await logout(context);
        return Future(() => false);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor:
              Theme.of(context).extension<CustomThemes>()?.headerPrimary ??
                  Theme.of(context).colorScheme.secondary,
          statusBarIconBrightness:
              Theme.of(context).extension<CustomThemes>()?.themeMode ??
                  Brightness.light,
          statusBarBrightness:
              Theme.of(context).extension<CustomThemes>()?.themeMode ??
                  Brightness.light,
        ),
        child: Scaffold(
            extendBodyBehindAppBar: true,
            //backgroundColor: Colors.white,
            backgroundColor:
                Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                    Colors.white,

            // extendBody: true,
            floatingActionButton: FloatingActionButton(
              onPressed: () async {
                Navigator.of(context).pushNamed("/ScanToPayScreen");

                // try {
                //   await AppHelper.platform
                //       .invokeMethod('cardScanToPay', {'data': ''});
                // } catch (e) {
                //   showCustomSnackBar(context, S.of(context).unable_to_open_page,
                //       isError: true);
                // }
              },
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [
                      Theme.of(context).extension<CustomThemes>()?.fabPrimary ??
                          Theme.of(context).colorScheme.secondary,
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.fabSecondary ??
                          Theme.of(context).colorScheme.secondary,
                    ])),
                child: SvgPicture.asset(
                  'assets/svg/ic_qr.svg',
                  color: Colors.white,
                ),
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: Stack(
              children: [
                // Positioned.fill(
                //   child: Container(
                //     decoration: BoxDecoration(
                //       gradient: LinearGradient(
                //         colors: [
                //           Theme.of(context)
                //                   .extension<CustomThemes>()
                //                   ?.bottomTabPrimary ??
                //               Theme.of(context).colorScheme.primary,
                //           Theme.of(context)
                //                   .extension<CustomThemes>()
                //                   ?.bottomTabSecondary ??
                //               Theme.of(context).colorScheme.primary,
                //         ],
                //         begin: Alignment.topLeft,
                //         end: Alignment.bottomRight,
                //       ),
                //     ),
                //   ),
                // ),
                BottomAppBar(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  height: 60,
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.bottomTabPrimary ??
                      Theme.of(context).colorScheme.primary,
                  shape: const CircularNotchedRectangle(),
                  notchMargin: 5,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      bottomBarItem(context, "Home", null,
                          assetImage: 'assets/bottom_nav/home.svg',
                          callback: () {
                        setState(() {
                          navCurrentIndex = 0;
                        });
                        _tabController.index = 0;
                      }, isActive: navCurrentIndex == 0),
                      bottomBarItem(
                        context,
                        "Services",
                        null,
                        assetImage: 'assets/bottom_nav/services.svg',
                        callback: () {
                          setState(() {
                            navCurrentIndex = 1;
                          });
                          _tabController.index = 1;
                        },
                        isActive: navCurrentIndex == 1,
                      ),
                      SizedBox(
                        width: minHeight,
                      ),
                      bottomBarItem(context, "Explore MTB", null,
                          assetImage: 'assets/svg/login/explore.svg',
                          callback: () {
                        setState(() {
                          navCurrentIndex = 2;
                        });
                        _tabController.index = 2;
                      }, isActive: navCurrentIndex == 2),
                      bottomBarItem(context, "Profile", null,
                          assetImage: 'assets/bottom_nav/user_profile.svg',
                          callback: () {
                        setState(() {
                          navCurrentIndex = 3;
                        });
                        _tabController.index = 3;
                      }, isActive: navCurrentIndex == 3),
                    ],
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).padding.top,
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      DashboardContent(),
                      DashboardServices(),
                      ExploreMTB(),
                      ProfileSetting()
                    ],
                  ),
                ),
              ],
            )),
      ),
    );
  }

  showStatusDialog(AppLoginResData data) {
    if (data.userReadOnly == "1" ||
        data.emailId == null ||
        data.emailId!.isEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10.0)),
          ),
          //backgroundColor: Colors.white,
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          builder: (context) => Container(
                decoration: BoxDecoration(
                    color:
                        Theme.of(context).extension<CustomThemes>()?.primary ??
                            Colors.white),
                child: Wrap(
                  children: [
                    Container(
                        width: double.infinity,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primary ??
                            Theme.of(context).colorScheme.primary,
                        padding: const EdgeInsets.all(8.0),
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            "User Status",
                            style: textBodyBold.copyWith(color: Colors.white),
                          ),
                        )),
                    Container(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.backgroundColor ??
                          Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: settingItem(
                            context,
                            FontAwesomeIcons.userCheck,
                            "User Profile Status",
                            "- Currently in ${data.userReadOnly == "0" ? 'Transaction' : 'Read-Only'} Mode",
                            data.userReadOnly == "0",
                            customTitle: data.userReadOnly == "0"
                                ? 'Transaction'
                                : 'Read-Only', () {
                          Navigator.of(context).pushNamed("/SwitchProfileMode",
                              arguments: !(data.userReadOnly == "0"));
                        }),
                      ),
                    ),
                    // Container(
                    //   color: Theme.of(context)
                    //           .extension<CustomThemes>()
                    //           ?.backgroundColor ??
                    //       Colors.white,
                    //   child: Padding(
                    //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    //     child: settingItem(
                    //         context,
                    //         FontAwesomeIcons.at,
                    //         "Email Verification Status",
                    //         "- Email address ${data.emailId != null && data.emailId!.isNotEmpty ? 'verified' : 'not verified'}",
                    //         data.emailId!.isNotEmpty,
                    //         customTitle:
                    //             data.emailId != null && data.emailId!.isNotEmpty
                    //                 ? "Verified"
                    //                 : "Not verified",
                    //         data.emailId!.isNotEmpty
                    //             ? null
                    //             : () {
                    //                 Navigator.of(context)
                    //                     .pushNamed("/UpdateProfileEmail");
                    //               },
                    //         showLine: false),
                    //   ),
                    // ),
                    SizedBox(
                      height: minHeight * 2,
                    )
                  ],
                ),
              ));
    }
  }
}
