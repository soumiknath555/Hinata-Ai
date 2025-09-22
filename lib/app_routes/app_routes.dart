import 'package:flutter/cupertino.dart';

import '../ui/chat_page.dart';
import '../ui/initial_page.dart';
import '../ui/splash_screen.dart';

class AppRoutes {
  static const String SPLASH_SCREEN= "/splash";
  //static const String CHAT_SCREEN= "/chat";
  static const String INITIAL_SCREEN= "/initial";

  static Map<String, Widget Function(BuildContext)> routes = {
    SPLASH_SCREEN : (context) =>  SplashScreen(),
   // CHAT_SCREEN : (context) => ChatPage(),
    INITIAL_SCREEN : (context) => InitialPage(),
  };
}