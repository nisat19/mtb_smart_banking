// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/offer_category_list_response.dart';
import 'package:mtb_smart_banking/views/card_offer/viewmodels/card_offer_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class CardOfferCategoryWiseMerchantListScreen extends ConsumerWidget {
  late CategoryList categoryList;
  CardOfferCategoryWiseMerchantListScreen({
    super.key,
    required this.categoryList,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offerData = ref.watch(cardOfferMerchatListProvider(categoryList));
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
        body: offerData.when(data: (data) {
          log(data.toString());
          return null;
        }, error: (Object error, StackTrace stackTrace) {
          return Text(S.of(context).failed_load_info);
        }, loading: () {
          return Center(
              child: Lottie.asset("assets/json/ic_mtb_loader.json",
                  height: 150.0));
        }),
      ),
    );
  }
}
