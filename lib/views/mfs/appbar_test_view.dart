import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class AppbarTestView extends StatefulWidget {
  const AppbarTestView({super.key});

  @override
  State<AppbarTestView> createState() => _TextViewState();
}

class _TextViewState extends State<AppbarTestView> {
  @override
  Widget build(BuildContext context) {
    // Get the height of the status bar
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    // Set status bar to transparent
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarIconBrightness:
          Theme.of(context).extension<CustomThemes>()?.themeMode ??
              Brightness.light, // Light icons for dark background
    ));

    return Scaffold(
      body: Column(
        children: [
          extendedAppbar(context, "Gradient Status Bar", false),
          const Expanded(
            child: Center(
              child: Text("Content goes here"),
            ),
          ),
        ],
      ),
    );
  }
}
