import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppText extends StatefulWidget {
  const AppText({
    required this.text,
    super.key,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.fontStyle,
    this.textDirection,
    this.textAlign,
    this.textDecoration,
    this.overflow,
    this.maxLines,
    this.height,
    this.decorationColor,
  });

  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final double? height;
  final Color? color;
  final FontStyle? fontStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final TextDecoration? textDecoration;
  final TextOverflow? overflow;
  final int? maxLines;
  final Color? decorationColor;

  @override
  State<AppText> createState() => _AppTextState();
}

class _AppTextState extends State<AppText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        fontSize: widget.fontSize?.sp ?? 12.sp,
        fontWeight: widget.fontWeight,
        color: widget.color ?? Colors.black,
        fontStyle: widget.fontStyle ?? FontStyle.normal,
        decoration: widget.textDecoration ?? TextDecoration.none,
        decorationColor: widget.decorationColor,
        height: widget.height,
      ),
      textAlign: widget.textAlign,
      textDirection: widget.textDirection ?? TextDirection.ltr,
      overflow: widget.overflow,
      maxLines: widget.maxLines,
    );
  }
}
