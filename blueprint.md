# Project Blueprint: All-in-One Video Downloader

## Overview

A mobile application for downloading videos from various social media platforms, monetized with Start.io ads.

## Key Features

*   Modern, premium dark theme.
*   URL input field with a "PASTE" button.
*   Support for multiple social media platforms (YouTube, TikTok, Instagram, Facebook, Snapchat).
*   "Analyze & Download" functionality.
*   Video preview with quality options.
*   Settings screen for default download quality.
*   Monetization with Start.io (banner and interstitial ads).

## Monetization

*   **Banner Ads:** A Start.io banner ad will be displayed at the bottom of the main screen.
*   **Interstitial Ads:** A full-screen interstitial ad will be shown when the "Analyze & Download" button is clicked.

## App Structure

```
/lib
|-- main.dart
|-- theme.dart
|-- screens
|   |-- home_screen.dart
|   '-- settings_screen.dart
|-- widgets
|   |-- social_icons.dart
|   '-- result_area.dart
|-- services
|   '-- video_downloader_service.dart
'-- utils
    '-- download_helper.dart
```

