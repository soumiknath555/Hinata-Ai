import 'dart:async';

import 'package:chat_bot/app_routes/app_routes.dart';
import 'package:chat_bot/utils/utils_helper.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 2), (){
      Navigator.pushReplacementNamed(context, AppRoutes.INITIAL_SCREEN);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.SECONDARY_BLACK,
      body: Center(
        child: Container(

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white30
          ),
          child: SizedBox(
              height: 100,
              width: 100,
              child: Image.asset("assets/images/bot_conversation.png")),
        ),
      ),
    );
  }
}
