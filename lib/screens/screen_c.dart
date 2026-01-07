import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator/common/app_filled_button.dart';
import 'package:navigator/common/app_text.dart';
import 'package:navigator/common/custom_text_form_field.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final phraseController = TextEditingController();
  final hashtagController = TextEditingController();
  final phraseFocusNode = FocusNode();
  final hashtagFocusNode = FocusNode();

  final Set<String> phraseHashtags = {};
  final Set<String> manualHashtags = {};

  final RegExp hashtagReg = RegExp(r'#\w+');
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    phraseController.addListener(_onPhraseChanged);
    hashtagController.addListener(_onHashtagChanged);
  }

  @override
  void dispose() {
    phraseController.dispose();
    hashtagController.dispose();
    phraseFocusNode.dispose();
    hashtagFocusNode.dispose();
    super.dispose();
  }

  void _onPhraseChanged() {
    if (_isUpdating) return;

    setState(() {
      _isUpdating = true;

      // Extract hashtags from phrase
      final matches = hashtagReg.allMatches(phraseController.text);
      phraseHashtags.clear();
      phraseHashtags.addAll(matches.map((m) => m.group(0)!));

      // Update hashtag field with combined hashtags
      _updateHashtagField();

      _isUpdating = false;
    });
  }

  void _onHashtagChanged() {
    if (_isUpdating) return;

    setState(() {
      _isUpdating = true;

      // Extract all hashtags from hashtag field
      final matches = hashtagReg.allMatches(hashtagController.text);
      final allCurrentHashtags = matches.map((m) => m.group(0)!).toSet();

      // Manual hashtags are those not in phrase
      manualHashtags.clear();
      manualHashtags.addAll(
        allCurrentHashtags.where((tag) => !phraseHashtags.contains(tag)),
      );

      _isUpdating = false;
    });
  }

  void _updateHashtagField() {
    // Combine phrase hashtags and manual hashtags
    final allHashtags = <String>[];
    allHashtags.addAll(phraseHashtags);
    allHashtags.addAll(manualHashtags);

    final newText = allHashtags.join(' ');
    if (hashtagController.text != newText) {
      hashtagController.text = newText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppText(text: "Screen C")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Phrase field with inline highlighting
            _buildPhraseField(),

            SizedBox(height: 16.h),

            // Hashtags field
            CustomTextFormField(
              hintText: "Add more hashtags here",
              labelText: "Hashtags",
              controller: hashtagController,
              focusNode: hashtagFocusNode,
              onChanged: (_) {},
              keyboardType: TextInputType.text,
              validator: null,
              maxLines: 3,
              minLine: 1,
            ),

            SizedBox(height: 8.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                "Hashtags from phrase are auto-added. You can add more manually.",
                style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
              ),
            ),

            SizedBox(height: 32.h),

            // Submit Button
            AppFilledButton(
              text: "Submit",
              onTap: () {
                GoRouter.of(context).pop({
                  'phrase': phraseController.text,
                  'hashtags': hashtagController.text,
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhraseField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "  Phrase",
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
          child: Stack(
            children: [
              // Invisible TextField for editing
              TextFormField(
                controller: phraseController,
                focusNode: phraseFocusNode,
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                maxLines: 3,
                minLines: 1,
                style: TextStyle(
                  color: Colors.transparent, // Make text transparent
                  fontSize: 16.sp,
                ),
                cursorColor: Colors.black,
                cursorHeight: 20.sp,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  hintText: "Type a phrase with #hashtags",
                  hintStyle: TextStyle(
                    color: Colors.black.withValues(alpha: 0.2),
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.12.w,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.black.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15.r),
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
              ),

              // Highlighted text overlay
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: phraseController.text.isEmpty
                        ? SizedBox.shrink()
                        : RichText(
                            text: TextSpan(
                              children: _buildHighlightedSpans(
                                phraseController.text,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<InlineSpan> _buildHighlightedSpans(String text) {
    final spans = <InlineSpan>[];
    int start = 0;

    final matches = hashtagReg.allMatches(text).toList();

    for (final match in matches) {
      if (match.start > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, match.start),
            style: TextStyle(color: Colors.black, fontSize: 16.sp),
          ),
        );
      }

      spans.add(
        TextSpan(
          text: text.substring(match.start, match.end),
          style: TextStyle(
            color: Colors.blue,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

      start = match.end;
    }

    if (start < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(start),
          style: TextStyle(color: Colors.black, fontSize: 16.sp),
        ),
      );
    }

    return spans;
  }
}
