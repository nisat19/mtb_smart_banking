import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HtmlFromAssets extends StatefulWidget {
  WebViewController controller;

  HtmlFromAssets({super.key, required this.controller});

  @override
  State<HtmlFromAssets> createState() => _HtmlFromAssetsState();
}

class _HtmlFromAssetsState extends State<HtmlFromAssets> {
  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: WebViewWidget(controller: widget.controller));
  }

  Future<void> initializeData() async {
    // String url = await rootBundle.loadString('assets/json/mtb_loader.html');

    // widget.controller.loadRequest(Uri.parse(url));
  }
}
