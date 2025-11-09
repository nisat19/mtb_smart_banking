// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously
import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:html/parser.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/microsite/view_models/microsite_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';
import 'package:webview_flutter/webview_flutter.dart';

final loadingPercentage = StateProvider<int>((ref) => 0);

/*
 * Updated By Arifur Rahaman Due to Binimoy Capability
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

class MicrositeContent extends ConsumerStatefulWidget {
  // Url, Type, Title
  Tuple3<MicroContentRespData, String, String> args;
  MicrositeContent({super.key, required this.args});

  @override
  ConsumerState<MicrositeContent> createState() => _MicrositeContentState();
}

class _MicrositeContentState extends ConsumerState<MicrositeContent> {
  late OverlayEntry loader;
  late final WebViewController _controller;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (widget.args.item1.url != null &&
        widget.args.item1.url!.contains('http') &&
        !widget.args.item1.isTapToTalk) {
      _controller = WebViewController(
        onPermissionRequest: (WebViewPermissionRequest request) =>
            request.grant(),
      )
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {
              ref.read(loadingPercentage.notifier).state = progress;
            },
            onPageStarted: (String url) {
              AppHelper.showLoader(context, loader);
            },
            onPageFinished: (String url) async {
              AppHelper.hideLoader(loader);
              if (url.contains(
                  ".mutualtrustbank.com/microsite/initiate_transaction")) {
                MicrositeRedirectResp response = await ref.read(
                    micrositeRedirectProvider(Tuple2(url, widget.args.item2))
                        .future);
                if (response.globalResponse!.isValid! &&
                    response.data != null) {
                  Navigator.of(context).popAndPushNamed("/MicrositePayment",
                      arguments: Tuple2(response, widget.args.item2));
                }
              }
            },
            onWebResourceError: (WebResourceError error) {},
            onNavigationRequest: (NavigationRequest request) {
              // if (request.url.startsWith('https://www.mutualtrustbank.com/')) {
              //   return NavigationDecision.navigate;
              // }
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.args.item1.url ?? ""));
    } else if (widget.args.item1.isTapToTalk) {
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..setNavigationDelegate(NavigationDelegate(
          onProgress: (int progress) {
            //ref.read(loadingPercentage.notifier).state = progress;
          },
          onPageStarted: (String url) {
            // AppHelper.showLoader(context, loader);
          },
          onPageFinished: (String url) async {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ))
        ..loadHtmlString(widget.args.item1.url ?? "");
    } else {
      Codec<String, String> stringToBase64 = utf8.fuse(base64);

      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..addJavaScriptChannel(
          'HTMLOUT',
          onMessageReceived: (JavaScriptMessage message) {
            processHTML(message.message);
          },
        )
        ..setNavigationDelegate(NavigationDelegate(
          onProgress: (int progress) {
            ref.read(loadingPercentage.notifier).state = progress;
          },
          onPageStarted: (String url) {
            // AppHelper.showLoader(context, loader);
          },
          onPageFinished: (String url) async {
            log("URL: $url");
            // AppHelper.hideLoader(loader);
            if (url.contains(
                "https://auth.mutualtrustbank.com/binimoyredirect/api/signature")) {
              injectJavaScript();
            }
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ))
        ..loadHtmlString(stringToBase64.decode(widget.args.item1.url ?? ""));
    }

    super.initState();
  }

  void injectJavaScript() async {
    if (Platform.isAndroid) {
      _controller.runJavaScript(
          "window.HTMLOUT.postMessage('<head>' + document.getElementsByTagName('html')[0].innerHTML + '</head>');");
    } else {
      String jsCode2 = """
            document.documentElement.outerHTML;
          """;

      _controller.runJavaScriptReturningResult(jsCode2).then((htmlVal) {
        print("Actual Data : $htmlVal");
        String htmlString = htmlVal.toString();
        print("HTML String : $htmlString");
        processHTML(htmlString);
      });
    }
  }

  void processHTML(String html) {
    try {
      debugPrint("HTML Content: $html");
      // Parse the HTML content using the `html` package
      final doc = parse(html);

      // Example of extracting data from the parsed HTML
      final bodyText = doc.body?.text;
      debugPrint("Extracted Body Text: $bodyText");

      // Further XML processing can be done here
      processXml(bodyText ?? "");
    } catch (e) {
      Navigator.of(context).pop(Tuple2('204', S.of(context).failed_load_info));
    }
  }

  Future<void> processXml(String xml) async {
    try {
      // Extract the <Code> value
      final codeRegExp = RegExp(r"<Code>(.*?)<\/Code>");
      final codeMatch = codeRegExp.firstMatch(xml);
      final code = codeMatch?.group(1) ?? "Code not found";

      // Extract the <Message> value
      final messageRegExp = RegExp(r"<Message>(.*?)<\/Message>");
      final messageMatch = messageRegExp.firstMatch(xml);
      final message = messageMatch?.group(1) ?? "Message not found";

      // Print the extracted values
      String encMsg = await message.encrypted();

      Navigator.of(context).pop(Tuple2(code, encMsg));
    } catch (e) {
      Navigator.of(context).pop(Tuple2('204', S.of(context).failed_load_info));
    }
  }

  @override
  Widget build(BuildContext context) {
    // int loadPercent = ref.watch(loadingPercentage);
    return WillPopScope(
      onWillPop: () async {
        if (widget.args.item2.toUpperCase() == "REGISTER") {
          await AppHelper.of(context).sesstionExpired(ref);
        } else {
          Navigator.of(context).pop();
        }

        return Future(() => false);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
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
                    context,
                    widget.args.item3.toString().isNotEmpty
                        ? widget.args.item3
                        : "Browse Web",
                    false),
                Expanded(
                  child: Stack(
                    children: [WebViewWidget(controller: _controller)],
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
