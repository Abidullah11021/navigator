import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator/common/app_filled_button.dart';
import 'package:navigator/common/app_rich_text.dart';
import 'package:navigator/common/app_text.dart';
import '../utils/router/paths.dart';

class ScreenB extends StatefulWidget {
  const ScreenB({super.key});

  @override
  State<ScreenB> createState() => _ScreenBState();
}

class _ScreenBState extends State<ScreenB> {
  String? phrase;
  String? hashtags;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppText(text: "Screen B"),
        leading: BackButton(
          onPressed: () => GoRouter.of(context).pop(hashtags),
        ),
      ),
      body: PopScope(
        onPopInvokedWithResult: (didPop, result) {
          GoRouter.of(context).pop(hashtags);
        },
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppFilledButton(
                text: "Go to screen C",
                onTap: () async {
                  final result = await GoRouter.of(
                    context,
                  ).push<Map<String, String>>(RoutePaths.screenC);
                  if (result != null) {
                    setState(() {
                      phrase = result['phrase'];
                      hashtags = result['hashtags'];
                    });
                  }
                },
              ),
              SizedBox(height: 24.h),
              if (phrase != null) ...[
                AppText(text: "Phrase"),
                AppRichText(text: phrase!),
                SizedBox(height: 16.h),
              ],
              if (hashtags != null) ...[
                AppText(text: "Hashtags"),
                AppRichText(text: hashtags!),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
