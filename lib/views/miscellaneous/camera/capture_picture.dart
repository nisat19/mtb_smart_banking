import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CapturePicture extends StatefulWidget {
  const CapturePicture({super.key});

  @override
  _CapturePictureState createState() => _CapturePictureState();
}

class _CapturePictureState extends State<CapturePicture> {
  late CameraDescription camera;
  late CameraController controller;
  List<CameraDescription> _availableCameras = [];
  bool _isInited = false;
  String _url = "";
  late OverlayEntry loader;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loader = AppHelper.overlayLoader(context);
      _availableCameras = await availableCameras();
      controller =
          CameraController(_availableCameras.first, ResolutionPreset.medium);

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
            extendedAppbar(context, S.of(context).capture_photo, false),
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
                    if (_availableCameras.length > 1 && _isInited)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                              height: 100,
                              width: 100,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: InkWell(
                                    onTap: () => {_toggleCameraLens()},
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        padding: const EdgeInsets.all(15),
                                        decoration: BoxDecoration(
                                          color: Colors.teal,
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.5),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.repeat,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                      ),
                                    ),
                                  ))),
                        ],
                      )
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: _isInited
            ? FloatingActionButton(
                child: const Icon(Icons.camera),
                onPressed: () async {
                  AppHelper.showLoader(context, loader);
                  await controller.takePicture().then((res) async {
                    AppHelper.hideLoader(loader);
                    setState(() {
                      _isInited = false;
                      _url = res.path;
                    });
                  });
                },
              )
            : const SizedBox.shrink(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }

  Future<void> _toggleCameraLens() async {
    // get current lens direction (front / rear)
    final lensDirection = controller.description.lensDirection;
    CameraDescription newDescription;
    if (lensDirection == CameraLensDirection.front) {
      newDescription = _availableCameras.firstWhere((description) =>
          description.lensDirection == CameraLensDirection.back);
    } else {
      newDescription = _availableCameras.firstWhere((description) =>
          description.lensDirection == CameraLensDirection.front);
    }

    controller = CameraController(newDescription, ResolutionPreset.max,
        enableAudio: true);
    try {
      await controller.initialize();
      // to notify the widgets that camera has been initialized and now camera preview can be done
      setState(() {});
    } catch (e) {
      print(e);
    }
  }
}
