import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

typedef OnTap<T> = void Function(double progress);

class WaveformProgressbar extends StatefulWidget {
  const WaveformProgressbar(
      {required this.color,
      required this.progressColor,
      this.progress = 0,
      this.onTap,
      super.key});
  final Color color;
  final Color progressColor;
  final OnTap? onTap;

  /// must be between 0 and 1.0
  final double progress;

  @override
  State<WaveformProgressbar> createState() => _WaveformProgressbarState();
}

class _WaveformProgressbarState extends State<WaveformProgressbar> {
  GlobalKey stickyKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    print('---progres: ${widget.progress}');
    return Stack(
      children: [
        ShaderMask(
          blendMode: BlendMode.modulate,
          shaderCallback: (rect) {
            return LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    stops: [widget.progress, widget.progress],
                    colors: [widget.progressColor, widget.color])
                .createShader(rect);
          },
          child: SvgPicture.asset(
            key: stickyKey,
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
            "assets/wave_form_simple.svg",
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
        ),
        // SvgPicture.asset(
        //   "assets/wave-form2.svg",
        //   colorFilter: const ColorFilter.mode(Colors.red,BlendMode.srcIn),
        // ),
      ],
    );
  }
}
