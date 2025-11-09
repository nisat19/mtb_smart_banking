import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/certificates/model/currency_dom.dart';
import 'package:mtb_smart_banking/views/mobile_recharge/mobile_contact_list_screen.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_download_response.dart';
import 'package:mtb_smart_banking/views/certificates/model/sanchayapatra_summary_response.dart';
import 'package:mtb_smart_banking/views/certificates/view_model/sanchayapatra_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

/* Created Nadia Akbar Tumpa 
Updated by Arifur Rahaman */

late OverlayEntry loader;
String urlString = '';
String docId = '';

class SanchayapatraCertificateDownload extends ConsumerStatefulWidget {
  const SanchayapatraCertificateDownload({super.key});

  @override
  ConsumerState<SanchayapatraCertificateDownload> createState() =>
      _SanchayapatraCertificateDownload();
}

class _SanchayapatraCertificateDownload
    extends ConsumerState<SanchayapatraCertificateDownload> {
  List<SanchayapatraData> sanchayapatraSummaryList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (Platform.isAndroid) {
      getSignature();
    }

    fetchSanchayapatraSummaryData();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  void fetchSanchayapatraSummaryData() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    SanchayapatraSummaryResponse data =
        await ref.watch(sanchayapatraSummaryListProvider.future);
    AppHelper.hideLoader(loader);
    if (data.data != null) {
      //sanchayapatraSummaryList = data.data!;
      // print('nadia top up list is: $topUpList');
      setState(() {
        sanchayapatraSummaryList = data.data!;
      });
    } else if (data.globalResponse?.isValid == false) {
      showCustomSnackBar(context, data.globalResponse!.message!, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }

  void downloadSanchayapatraCertificate() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    SanchayapatraDownloadResponse data = await ref.read(
        sanchayapatraCertificateDownlodProvider(Tuple2('Sanchayapatra', docId))
            .future);

    AppHelper.hideLoader(loader);
    if (data.data != null) {
      setState(() {
        urlString = data.data!.sourceUrl!;
      });
      AppHelper.launchURL(urlString);
    } else if (data.globalResponse?.isValid == false) {
      showCustomSnackBar(context, data.globalResponse!.message!, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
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
        body: Column(
          children: [
            extendedAppbar(
                context, S.of(context).sanchayapatra_certificate, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: sanchayapatraSummaryList.isNotEmpty
                    ? ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: sanchayapatraSummaryList.length,
                        itemBuilder: (context, index) {
                          final sanchayapatraData =
                              sanchayapatraSummaryList[index];
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Fiscal Year',
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        sanchayapatraSummaryList[index]
                                            .finYear!,
                                        style: textBodyBold,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'NID Number',
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        sanchayapatraSummaryList[index].nid!,
                                        style: textBodyBold,
                                      ),
                                    ],
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      setState(() {
                                        docId = sanchayapatraData.docId!;
                                      });
                                      downloadSanchayapatraCertificate();
                                    },
                                    icon: Icon(
                                      Icons.download,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      size: 30,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : noDataFoundWidget(context, S.of(context).not_available),
              ),
            ),
          ],
        ),

        // bottomNavigationBar: BottomAppBar(
        //   child: Padding(
        //     padding: const EdgeInsets.all(16.0),
        //     child: ElevatedButton(
        //       onPressed: () {
        //         // Navigate to home or perform any other action
        //       },
        //       child: Text('Home'),
        //       style: ElevatedButton.styleFrom(
        //         backgroundColor: Colors.green,
        //         padding: const EdgeInsets.symmetric(vertical: 16),
        //       ),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
