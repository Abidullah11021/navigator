import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator/common/app_filled_button.dart';
import 'package:navigator/common/app_text.dart';
import 'package:navigator/utils/router/paths.dart';
import 'package:navigator/utils/router/router.dart';

class ScreenA extends StatefulWidget {
  const ScreenA({super.key});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  /// 🔔 Triggered when landing BACK on Screen A
  @override
  void didPopNext() {
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      if (hashtags != null) {
        showDialog(
          context: context,
          builder: (_) =>
              const AlertDialog(title: AppText(text: "Congratulations🎉")),
        );
      }
    });
  }

  String? hashtags;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: AppText(text: "Screen A"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AppFilledButton(
            text: "Go to screen B",
            onTap: () async {
              final result = await GoRouter.of(
                context,
              ).push<String>(RoutePaths.screenB);
              if (result != null) {
                setState(() {
                  hashtags = result;
                });
              }
            },
          ),
        ),
      ),
    );
  }
}
