import 'package:flutter/material.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';

class SimpleButton extends StatelessWidget {
  final TypeSimpButton type;
  final String content;
  final Widget? child;
  final double width;
  final double height;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final bool? enable;
  const SimpleButton(
      {super.key,
      required this.type,
      required this.content,
      required this.width,
      this.textStyle,
      this.child,
      required this.height,
      this.enable,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return WrapDisableMultiClick(
      onTap: () {
        if (enable ?? true) onTap();
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: (enable ?? true) ? type.color : Colors.grey,
          border: Border.all(
              color: (enable ?? true) ? type.borderColor : MyColor.neutral100,
              width: 3.width),
          borderRadius: BorderRadius.circular(16.height),
        ),
        child: Center(
          child: Align(
            alignment: Alignment.center,
            child: child ??
                Text(
                  content,
                  textAlign: TextAlign.center,
                  style: textStyle ??
                      MyTextStyle.weight700With(
                              size: 16.height, lineHeight: 24.height)
                          .copyWith(color: type.textColor),
                ),
          ),
        ),
      ),
    );
  }
}

class DokunDokunButton extends StatefulWidget {
  final TypeSimpButton type;
  final String content;
  final Widget? child;
  final double width;
  final double height;
  final TextStyle? textStyle;
  final VoidCallback onTap;
  final bool? enable;

  const DokunDokunButton({
    super.key,
    required this.type,
    required this.content,
    required this.width,
    this.textStyle,
    this.child,
    required this.height,
    this.enable,
    required this.onTap,
  });

  @override
  _DokunDokunButtonState createState() => _DokunDokunButtonState();
}

class _DokunDokunButtonState extends State<DokunDokunButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    _animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 25),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    // Bắt đầu hoạt hình
    _controller.forward(from: 0.0).whenComplete(() {
      // Kết thúc hoạt hình và dừng lại
      _controller.reset();
    });
    // Thực hiện hành động khi nhấn nút
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: SimpleButton(
            type: widget.type,
            content: widget.content,
            width: widget.width,
            height: widget.height,
            textStyle: widget.textStyle,
            child: widget.child,
            onTap: _handleTap,
            enable: widget.enable,
          ),
        );
      },
    );
  }
}