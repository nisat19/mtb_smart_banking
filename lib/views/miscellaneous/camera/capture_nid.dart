import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CaptureNid extends ConsumerStatefulWidget {
  const CaptureNid({super.key});

  @override
  _CaptureNidState createState() => _CaptureNidState();
}

class _CaptureNidState extends ConsumerState<CaptureNid> {
  late CameraDescription camera;
  late CameraController controller;
  bool _isInited = false;
  String _url = "";
  late OverlayEntry loader;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loader = AppHelper.overlayLoader(context);
      final cameras = await availableCameras();
      controller = CameraController(cameras.first, ResolutionPreset.medium);
      controller.initialize().then((value) => {
            setState(() {
              _isInited = true;
            })
          });
    });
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
            extendedAppbar(context, S.of(context).capture_nid, false),
            Expanded(
              child: SizedBox(
                height: double.infinity,
                width: double.infinity,
                // child: _isInited ? CameraPreview(controller) : Container()
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Expanded(
                          child: _isInited
                              ? AspectRatio(
                                  aspectRatio: controller.value.aspectRatio,
                                  child: CameraPreview(controller),
                                )
                              : _url.isNotEmpty
                                  ? Image.file(File(_url))
                                  : Container(),
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              if (!_isInited)
                                SizedBox(
                                    height: 100,
                                    width: 100,
                                    child: Align(
                                        alignment: Alignment.center,
                                        child: InkWell(
                                          onTap: () => {
                                            setState(() {
                                              _isInited = true;
                                              _url = "";
                                            })
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Icon(
                                              Icons.refresh,
                                              size: 34,
                                            ),
                                          ),
                                        ))),
                              if (_url.isNotEmpty)
                                SizedBox(
                                    height: 100,
                                    width: 100,
                                    child: Align(
                                        alignment: Alignment.center,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.pop(context, _url);
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.all(8.0),
                                            child: Icon(
                                              Icons.check,
                                              size: 34,
                                            ),
                                          ),
                                        )))
                            ],
                          ),
                        )
                      ],
                    ),
                    if (_url.isEmpty)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            S.of(context).place_nid,
                            style: textBody.copyWith(color: Colors.red),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                                height: 300,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 8.0),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.red,
                                    ),
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5)))),
                          ),
                        ],
                      )
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.camera),
          onPressed: () async {
            AppHelper.showLoader(context, loader);
            await controller.takePicture().then((res) async {
              AppHelper.hideLoader(loader);
              setState(() {
                _isInited = false;
                _url = res.path;
              });

              final String result = await AppHelper.platform
                  .invokeMethod('getNIDText', {'path': res.path});
              String data = jsonEncode(result);
              // ignore: use_build_context_synchronously
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  content: Text(data,
                      style: textBody.copyWith(color: Colors.white))));
            });
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}
