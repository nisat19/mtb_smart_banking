import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class SvgAnimatedLoader extends StatefulWidget {
  final List<String> svgPaths; // List of SVG file paths
  final Duration duration;

  SvgAnimatedLoader(
      {required this.svgPaths, this.duration = const Duration(seconds: 1)});

  @override
  _SvgAnimatedLoaderState createState() => _SvgAnimatedLoaderState();
}

class _SvgAnimatedLoaderState extends State<SvgAnimatedLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _frameAnimation;
  int _currentFrame = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();

    _frameAnimation =
        IntTween(begin: 0, end: widget.svgPaths.length - 1).animate(_controller)
          ..addListener(() {
            setState(() {
              _currentFrame = _frameAnimation.value;
            });
          });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // return SvgPicture.asset(
    //   widget.svgPaths[_currentFrame],
    //   width: 100,
    // );
    return Lottie.asset(widget.svgPaths[_currentFrame], height: 200.0);
  }
}
