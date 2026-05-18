import 'package:flutter/material.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/theme.dart';
import 'package:startapp_sdk/startapp.dart';
import 'dart:developer' as developer;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Start.io SDK with your App ID
  await StartAppSDK.init(
    appId: "204886367",
    onSuccess: () => developer.log("Start.io SDK Initialization Complete"),
    onFailure: (error) => developer.log("Start.io SDK Initialization Failed: $error"),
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
