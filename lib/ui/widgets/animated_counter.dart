import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedCounter extends StatelessWidget {
  final num value;
  final String? suffix;
  final TextStyle? textStyle;

  const AnimatedCounter({
    required this.value,
    this.suffix,
    this.textStyle,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final style =
        textStyle ??
        GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold);
    return Text.rich(
      TextSpan(
        children: [
          WidgetSpan(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.toDouble()),
              duration: const Duration(seconds: 2),
              builder: (context, val, child) =>
                  Text(val.toStringAsFixed(0), style: style),
            ),
          ),
          if (suffix != null) TextSpan(text: suffix, style: style),
        ],
      ),
    );
  }
}
