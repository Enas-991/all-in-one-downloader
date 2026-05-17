# All-in-One Video Downloader

## Overview

This is a Flutter application for downloading videos from various social media platforms. The app features a premium dark theme and is now structured for monetization using Start.io ads.

## Monetization Update: Switched from AdMob to Start.io (Simulated)

The app has been migrated from AdMob to Start.io for monetization. However, the official `startapp_flutter` package on `pub.dev` does not currently support null safety, which is essential for this project. 

Therefore, the integration is **simulated**. All the necessary code structure, placeholders, and logic are in place. Once a null-safe version of the Start.io package is available, you will only need to uncomment the relevant code sections and add your App ID to make it fully functional.

## Features

*   **Premium Dark Theme**: A visually appealing dark UI for a modern look and feel.
*   **Simulated Start.io Monetization**:
    *   **Banner Ad**: A placeholder widget is displayed at the bottom of the `HomeScreen` to represent where the Start.io banner ad will appear.
    *   **Interstitial Ad**: When the "Analyze & Download" button is clicked, a dialog box simulates the appearance of a full-screen interstitial ad.
*   **Simple UI**: A clean interface focused on the core functionality.
*   **Video URL Input**: A central text field for pasting video links.

## Project Structure & Integration Points

*   `lib/main.dart`: 
    *   Contains commented-out code for initializing the Start.io SDK.
    *   **This is where you need to add your Start.io App ID.**
*   `lib/home_screen.dart`:
    *   The `StartioBannerPlaceholder` widget simulates the banner ad's layout.
    *   The `_showStartioInterstitial` function simulates the interstitial ad logic using a dialog.
*   `android/app/src/main/AndroidManifest.xml`: Cleaned of all AdMob-specific metadata.
*   `pubspec.yaml`: The `google_mobile_ads` package has been removed.

## Action Plan: How to Enable Real Start.io Ads

Follow these steps once a null-safe Start.io package is available:

1.  **Add Dependency**: Add the `startapp_flutter` package to your `pubspec.yaml`.
2.  **Initialize SDK in `lib/main.dart`**:
    *   Uncomment the `startapp_flutter` import.
    *   Uncomment the `StartApp.initialize(...)` block.
    *   **Replace `"YOUR_STARTIO_APP_ID"` with your actual App ID from your Start.io developer account.**

    ```dart
    // In lib/main.dart
    /*
    StartApp.initialize(
      appId: "YOUR_STARTIO_APP_ID", // <-- REPLACE THIS!
      testAds: true, 
    );
    */
    ```

3.  **Implement Ads in `lib/home_screen.dart`**:
    *   Uncomment the `startapp_flutter` import.
    *   **Banner Ad**: Replace the `<StartioBannerPlaceholder/>` widget with the actual `StartAppBanner` widget.
    *   **Interstitial Ad**: In the `_showStartioInterstitial` function, remove the `showDialog` simulation and replace it with the call to `StartApp.showInterstitialAd();`.

This simulated setup allows for continued development, and you can quickly enable Start.io monetization when the package is updated.
