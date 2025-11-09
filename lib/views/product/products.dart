// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/permission_handler.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/product/product_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class Products extends ConsumerStatefulWidget {
  const Products({super.key});

  @override
  ConsumerState<Products> createState() => _ProductsState();
}

class _ProductsState extends ConsumerState<Products>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late OverlayEntry loader;
  List<ProductData> data = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    data = ref.read(productListDataState);
    _tabController = TabController(length: data.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  // Future<void> _handleStartScreen() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   bool isopen = (prefs.getBool('open') ?? false);
  //   bool isPass = await checkHasPermission(isopen: isopen);
  //   // Navigator.of(context)
  //   //     .pushNamedAndRemoveUntil('/Ground', (Route<dynamic> route) => false);
  //   AppHelper.hideLoader(loader);
  // }

  Future<bool> checkHasPermission({required bool isopen}) async {
    Overlay.of(context).insert(loader);
    bool ispass = await PermissionHandler().requestPermission();
    AppHelper.hideLoader(loader);
    return ispass;
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    // double appHeight = AppBar().preferredSize.height;

    // CupertinoDialogAction(
    //           isDefaultAction: false,
    //           child: Text(S.of(context).yes),
    //           onPressed: () async {
    //             Navigator.of(context).pop();
    //             Navigator.of(context).pop();
    //           },
    //         ),
    //         CupertinoDialogAction(
    //           isDefaultAction: false,
    //           child: Text(S.of(context).no),
    //           onPressed: () {
    //             Navigator.of(context).pop();
    //           },
    //         )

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
                  context, S.of(context).mtb_product_features, false),
              Expanded(
                child: Column(
                  children: [
                    // Container(
                    //   decoration: BoxDecoration(
                    //       image: DecorationImage(
                    //     image: AssetImage('assets/shape.jpg'),
                    //     fit: BoxFit.fill,
                    //   )),
                    //   child: Padding(
                    //     padding:
                    //         const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
                    //     child: SizedBox(
                    //       width: SizeConfig.screenWidth,
                    //       child: Column(
                    //         children: [
                    //           SizedBox(
                    //             height: appHeight - 8,
                    //           ),
                    //           Text(S.of(context).mtb_product_features,
                    //               style: textLarge.copyWith(color: Colors.white)),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    if (ref.read(agentInfoDataState).agentName != null &&
                        ref.read(agentInfoDataState).agentName!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.of(context).welcome),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  ref.read(agentInfoDataState).agentName!,
                                  style: textTitle.copyWith(fontSize: 18),
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .pushNamed("/ChangePassword");
                                  },
                                  child: Text(
                                    S.of(context).change_password,
                                    style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    Expanded(
                        child: TabBarView(
                            controller: _tabController,
                            children: loadProductItem())),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: TabBar(
                        padding: EdgeInsets.zero,
                        indicatorPadding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.zero,
                        controller: _tabController,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        tabs: loadProductTab(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  List<ProductList> loadProductItem() {
    List<ProductList> items = [];
    for (var i = 0; i < data.length; i++) {
      items.add(ProductList(
          data: data[i].products ?? [],
          type: getProductType(data[i].typeId ?? "1")));
    }

    return items;
  }

  List<Tab> loadProductTab() {
    List<Tab> items = [];
    for (var i = 0; i < data.length; i++) {
      items.add(Tab(
        icon: getProductIcon(data[i].typeId!),
        iconMargin: const EdgeInsets.all(4),
        text: getProductTypeTitle(getProductType(data[i].typeId!)),
      ));
    }

    return items;
  }

  ProductType getProductType(String pos) {
    switch (pos) {
      case "2":
        return ProductType.LOAN;
      case "3":
        return ProductType.CARD;
      default:
        return ProductType.ACCOUNT;
    }
  }

  Icon getProductIcon(String pos) {
    switch (pos) {
      case "2":
        return  Icon(FontAwesomeIcons.creditCard, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary);
      case "3":
        return  Icon(FontAwesomeIcons.moneyBillAlt, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary);
      default:
        return  Icon(FontAwesomeIcons.users, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary);
    }
  }

  String getProductTypeTitle(ProductType productType) {
    switch (productType) {
      case ProductType.LOAN:
        return S.of(context).loan;
      case ProductType.CARD:
        return S.of(context).card;
      default:
        return S.of(context).account;
    }
  }
}
