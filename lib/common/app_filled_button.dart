import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppFilledButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color? color;
  final double? width;
  final double? height;
  final double? textSize;
  final double? radius;
  final Widget? icon;
  final bool isIconInRight;
  final Color? textColor;
  final double? spaceBetweenIconAndText;

  const AppFilledButton({
    required this.text,
    required this.onTap,
    super.key,
    this.color,
    this.height,
    this.width,
    this.textSize,
    this.radius,
    this.icon,
    this.textColor,
    this.isIconInRight = true,
    this.spaceBetweenIconAndText,
  });

  @override
  Widget build(BuildContext context) {
    final buttonContent = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: width == null ? MainAxisSize.min : MainAxisSize.max,
      children: [
        if (icon != null && !isIconInRight) ...[
          icon!,
          SizedBox(width: spaceBetweenIconAndText?.w ?? 4.w),
        ],
        // 👇 Added Flexible to prevent overflow
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            softWrap: false,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textColor ?? Colors.white,
              fontSize: textSize ?? 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (icon != null && isIconInRight) ...[
          SizedBox(width: spaceBetweenIconAndText?.w ?? 4.w),
          icon!,
        ],
      ],
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color ?? Colors.green.shade400,
            color ?? Colors.green.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(radius ?? 15.r),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          elevation: 2,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 15.r),
          ),
          shadowColor: Colors.transparent,
          minimumSize: Size(width?.w ?? 0, height?.h ?? 55.h),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            height: height?.h ?? 55.h,
            width: width?.w,
            child: Center(child: buttonContent),
          ),
        ),
      ),
    );
  }
}
