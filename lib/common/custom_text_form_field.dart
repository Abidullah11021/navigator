import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    required this.labelText,
    this.keyboardType = TextInputType.text,
    this.validator,
    super.key,
    this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.focusNode,
    this.onSaved,
    this.onEditingComplete,
    this.controller,
    this.autofocus = false,
    this.enabled = true,
    this.onChanged,
    this.prefixIcon,
    this.onTap,
    this.minLine = 1,
    this.maxLines = 1,
    this.radius,
    this.inputFormatters,
    this.fillColor = Colors.white,
    this.textInputAction = TextInputAction.next,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.readOnly,
    this.labelColor,
    this.textColor,
    this.suffixIconMaxHeight,
    this.showEditIcon = false,
    this.textCapitalization = TextCapitalization.none,
    this.onFieldSubmitted,
  });

  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String labelText;
  final String? hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final Color? fillColor;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final List<TextInputFormatter>? inputFormatters;
  final void Function()? onEditingComplete;
  final VoidCallback? onTap;
  final void Function(String?)? onChanged;
  final void Function(String)? onFieldSubmitted; // ✅ Added this line
  final TextEditingController? controller;
  final bool autofocus;
  final bool enabled;
  final int maxLines;
  final int minLine;
  final double? radius;
  final bool? readOnly;
  final Color? labelColor;
  final Color? textColor;
  final double? suffixIconMaxHeight;
  final bool showEditIcon;
  final TextCapitalization textCapitalization;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool readOnly = false;
  void onTapEdit() {
    setState(() {
      readOnly = !readOnly;
    });
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      readOnly = widget.showEditIcon;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.labelText.isEmpty
            ? const SizedBox()
            : Text(
                "  ${widget.labelText}",
                style: TextStyle(
                  fontSize: 17.sp,
                  color: Colors.black.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.10.w,
                ),
              ),
        SizedBox(height: 3.h),
        Container(
          width: 366.w,
          constraints: BoxConstraints(minHeight: 57.h),
          child: TextFormField(
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            onTapUpOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            textCapitalization: widget.textCapitalization,
            onTap: widget.onTap,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            onChanged: widget.onChanged,
            autofocus: widget.autofocus,
            enabled: widget.enabled,
            controller: widget.controller,
            keyboardType: widget.keyboardType,
            obscureText: widget.obscureText,
            maxLines: widget.maxLines,
            minLines: widget.minLine,
            validator: widget.validator,
            readOnly: widget.readOnly ?? readOnly,
            onSaved: widget.onSaved,
            onEditingComplete: widget.onEditingComplete,
            textInputAction: widget.textInputAction,
            inputFormatters: widget.inputFormatters,
            obscuringCharacter: '●',
            focusNode: widget.focusNode,
            onFieldSubmitted: widget.onFieldSubmitted, // ✅ Added this line
            style: TextStyle(
              color: widget.textColor ?? Colors.black,
              fontSize: 16.sp,
            ),
            cursorColor: Colors.black,
            cursorHeight: 20.sp,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              prefixIcon: widget.prefixIcon,
              hintText: widget.hintText,
              hintStyle: TextStyle(
                color: !widget.enabled
                    ? Colors.black.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.2),
                fontSize: 17.sp,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.12.w,
              ),
              errorStyle: TextStyle(fontSize: 12.sp, color: Colors.red),
              errorMaxLines: 2,
              filled: true,
              fillColor: widget.fillColor,
              suffixIconConstraints: BoxConstraints(
                maxHeight: widget.suffixIconMaxHeight ?? 24.r,
              ),
              prefixIconConstraints: BoxConstraints(maxHeight: 24.r),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color:
                      widget.enabledBorderColor ??
                      Colors.black.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.focusedBorderColor ?? Colors.black,
                ),
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.red),
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color:
                      widget.enabledBorderColor ??
                      Colors.black.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
              ),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.black.withValues(alpha: 0.2),
                ),
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular((widget.radius ?? 15).r),
                borderSide: BorderSide(color: Colors.black),
              ),
              suffixIcon: (widget.showEditIcon && readOnly)
                  ? GestureDetector(
                      onTap: () {
                        onTapEdit();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: Icon(
                          Icons.edit_outlined,
                          size: 20.sp,
                          color: Colors.black.withValues(alpha: 0.2),
                        ),
                      ),
                    )
                  : widget.suffixIcon,
            ),
          ),
        ),
      ],
    );
  }
}
