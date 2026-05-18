import 'package:flutter/material.dart';
import 'package:unity_ads_plugin/unity_ads_plugin.dart';
import 'dart:io' show Platform;
import 'dart:developer' as developer;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // **IMPORTANT: UNITY ADS INTEGRATION**
  // 1. Replace with your actual placement IDs.
  String get _bannerPlacementId => Platform.isAndroid ? 'Banner_Android' : 'iOS_Banner';
  String get _interstitialPlacementId => Platform.isAndroid ? 'Interstitial_Android' : 'iOS_Interstitial';

  @override
  void initState() {
    super.initState();
    _loadAds();
  }

  void _loadAds() {
    UnityAds.load(
      placementId: _interstitialPlacementId,
      onComplete: (placementId) => developer.log('Load Complete: $placementId'),
      onFailed: (placementId, error, message) => developer.log('Load Failed: $placementId, $error, $message'),
    );
  }

  void _showInterstitialAd() {
    UnityAds.showVideoAd(
      placementId: _interstitialPlacementId,
      onStart: (placementId) => developer.log('Video Ad $placementId started'),
      onClick: (placementId) => developer.log('Video Ad $placementId click'),
      onSkipped: (placementId) => developer.log('Video Ad $placementId skipped'),
      onComplete: (placementId) {
        developer.log('Video Ad $placementId completed');
        _loadAds(); // Pre-load the next ad
      },
      onFailed: (placementId, error, message) => developer.log('Video Ad $placementId failed: $error $message'),
    );
  }

  void _handleAnalyzeAndDownload() {
    developer.log("Analyze & Download button clicked");
    _showInterstitialAd();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All-in-One Downloader'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const TextField(
                    decoration: InputDecoration(
                      hintText: 'Paste video link here...',
                      suffixIcon: Icon(Icons.paste),
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: _handleAnalyzeAndDownload,
                    child: const Text('Analyze & Download'),
                  ),
                ],
              ),
            ),
          ),
          // Unity Banner Ad at the bottom
          UnityBannerAd(
            placementId: _bannerPlacementId,
            onLoad: (placementId) => developer.log('Banner loaded: $placementId'),
            onClick: (placementId) => developer.log('Banner clicked: $placementId'),
            onFailed: (placementId, error, message) => developer.log('Banner failed: $placementId, $error, $message'),
          ),
        ],
      ),
    );
  }
}
