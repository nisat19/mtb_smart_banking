import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class BinimoyProfile extends ConsumerStatefulWidget {
  const BinimoyProfile({super.key});

  @override
  ConsumerState<BinimoyProfile> createState() => _BinimoyProfileState();
}

class _BinimoyProfileState extends ConsumerState<BinimoyProfile> {
  final floatingVisibility = StateProvider((ref) => true);
  @override
  Widget build(BuildContext context) {
    final accountDetailProvider = ref.watch(binimoyProfileProvider);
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
              extendedAppbar(context, "Binimoy Profile", false),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: accountDetailProvider.when(data: (data) {
                      if (data.data != null) {
                        List<Widget> views = [
                          itemView("Full Name", data.data!.fullName),
                          itemView("Father Name", data.data!.fatherName),
                          itemView("Mother Name", data.data!.motherName),
                          itemView("Binimoy VID", data.data!.virtualID),
                          itemView("Date of Birth", data.data!.dateOfBirth),
                          itemView("District", data.data!.district),
                          itemView("Email", data.data!.email),
                          itemView("Contact", data.data!.contactNo),
                          itemView("PostalCode", data.data!.postalCode),
                          itemView("Address",
                              "${data.data!.addressLine1}\n${data.data!.addressLine1}"),
                          itemView("NID", data.data!.nID),
                          itemView("TIN", data.data!.tIN),
                        ];

                        // List<Widget> accounts = [];
                        // if (data.data!.accounts != null && data.data!.accounts!.isNotEmpty) {
                        //   views.add(Padding(
                        //     padding: const EdgeInsets.all(8.0),
                        //     child: widgetTitleBold(context, "Accounts"),
                        //   ));
                        //   accounts
                        //       .addAll(data.data!.accounts!.map((e) => profileView(e)).toList());
                        // }
                        // views.addAll(accounts);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: views,
                        );
                      } else {
                        return noDataFoundWidget(
                            context,
                            data.globalResponse != null &&
                                    data.globalResponse!.executionMessage !=
                                        null
                                ? data.globalResponse!.executionMessage!
                                : S.of(context).failed_load_info);
                      }
                    }, error: (Object error, StackTrace stackTrace) {
                      return Text(S.of(context).failed_load_info);
                    }, loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    }),
                  ),
                ),
              ),
            ],
          )),
    );
  }

  // Widget profileView(BinimoyAccountDetaiRespAccounts e) {
  //   return Padding(
  //     padding: const EdgeInsets.all(8.0),
  //     child: Container(
  //         width: double.infinity,
  //         decoration: CustomStyle.of(context).getCBoxdecortion(),
  //         padding: const EdgeInsets.all(8.0),
  //         child: Text(e.accountNumber!)),
  //   );
  // }

  Widget itemView(String title, String? value) {
    if (value == null || value.isEmpty) {
      return Container();
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textSmall.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
            Text(
              value,
              style: textBodyBold,
            )
          ],
        ),
      ),
    );
  }
}
