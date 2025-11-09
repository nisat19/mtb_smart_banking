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

class MicrositeDialog extends ConsumerStatefulWidget {
  // Url, Type, Title
  Tuple3<String, String, String> args;
  MicrositeDialog({super.key, required this.args});

  @override
  ConsumerState<MicrositeDialog> createState() => _MicrositeDialogState();
}

class _MicrositeDialogState extends ConsumerState<MicrositeDialog> {
  late OverlayEntry loader;
  late final WebViewController _controller;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });

    if (
        widget.args.item1.contains('http')) {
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
            },
            onWebResourceError: (WebResourceError error) {},
            onNavigationRequest: (NavigationRequest request) {
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.args.item1));
    } 

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // int loadPercent = ref.watch(loadingPercentage);
    return WebViewWidget(controller: _controller);
  }
}
