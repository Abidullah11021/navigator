import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppRichText extends StatefulWidget {
  const AppRichText({
    required this.text,
    super.key,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.fontStyle,
    this.textAlign,
    this.textDirection,
    this.textDecoration,
    this.overflow,
    this.maxLines,
    this.height,
    this.decorationColor,
    this.hashtagColor,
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
  final Color? hashtagColor; // color for hashtags

  @override
  State<AppRichText> createState() => _AppRichTextState();
}

class _AppRichTextState extends State<AppRichText> {
  @override
  Widget build(BuildContext context) {
    // Regex to detect hashtags
    final RegExp hashtagReg = RegExp(r'\B#\w\w+');

    // Split text into TextSpans with highlighted hashtags
    List<TextSpan> spans = [];
    int start = 0;

    for (final match in hashtagReg.allMatches(widget.text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(
            text: widget.text.substring(start, match.start),
            style: TextStyle(
              fontSize: widget.fontSize?.sp ?? 12.sp,
              fontWeight: widget.fontWeight,
              color: widget.color ?? Colors.black,
              fontStyle: widget.fontStyle ?? FontStyle.normal,
              decoration: widget.textDecoration ?? TextDecoration.none,
              decorationColor: widget.decorationColor,
              height: widget.height,
            ),
          ),
        );
      }

      spans.add(
        TextSpan(
          text: widget.text.substring(match.start, match.end),
          style: TextStyle(
            fontSize: widget.fontSize?.sp ?? 12.sp,
            fontWeight: widget.fontWeight,
            color: widget.hashtagColor ?? Colors.blue,
            fontStyle: widget.fontStyle ?? FontStyle.normal,
            decoration: widget.textDecoration ?? TextDecoration.none,
            decorationColor: widget.decorationColor,
            height: widget.height,
          ),
        ),
      );

      start = match.end;
    }

    // Add remaining text
    if (start < widget.text.length) {
      spans.add(
        TextSpan(
          text: widget.text.substring(start),
          style: TextStyle(
            fontSize: widget.fontSize?.sp ?? 12.sp,
            fontWeight: widget.fontWeight,
            color: widget.color ?? Colors.black,
            fontStyle: widget.fontStyle ?? FontStyle.normal,
            decoration: widget.textDecoration ?? TextDecoration.none,
            decorationColor: widget.decorationColor,
            height: widget.height,
          ),
        ),
      );
    }

    return RichText(
      textAlign: widget.textAlign ?? TextAlign.start,
      textDirection: widget.textDirection ?? TextDirection.ltr,
      maxLines: widget.maxLines,
      overflow: widget.overflow ?? TextOverflow.visible,
      text: TextSpan(children: spans),
    );
  }
}
