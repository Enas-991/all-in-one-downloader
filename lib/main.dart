import 'package:flutter/material.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/theme.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import 'dart:io' show Platform;
import 'dart:developer' as developer;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // **IMPORTANT: UNITY ADS INTEGRATION**
  // 1. Replace "YOUR_ANDROID_GAME_ID" and "YOUR_IOS_GAME_ID" with your actual Unity Game IDs.
  String gameId = Platform.isAndroid
      ? '6117293'
      : 'YOUR_IOS_GAME_ID';

  await UnityAds.init(
    gameId: gameId,
    onComplete: () {
      developer.log('Unity Ads Initialization Complete');
    },
    onFailed: (error, message) {
      developer.log('Unity Ads Initialization Failed: $error $message');
    },
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'All-in-One Downloader',
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
