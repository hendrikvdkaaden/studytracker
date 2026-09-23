import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Legal URLs required by App Store Review Guideline 3.1.2 and by Google
/// Play's subscription policy.
///
/// Both stores demand that terms and a privacy policy are reachable from the
/// paywall before an app with an auto-renewing subscription is approved, and
/// each wants its own subscription management screen — sending a Play user to
/// Apple's page is both useless and a review finding.
class LegalLinks {
  /// Apple's standard EULA. Use this unless you host your own terms — in that
  /// case the same URL must also be entered in App Store Connect.
  static const String _appleTermsOfUse =
      'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/';

  /// Google Play's terms of service, the Play-side counterpart to Apple's
  /// standard EULA.
  static const String _playTermsOfUse =
      'https://play.google.com/about/play-terms/';

  /// Terms for the store the app was installed from.
  static String get termsOfUse =>
      Platform.isIOS ? _appleTermsOfUse : _playTermsOfUse;

  /// Must point at a publicly reachable page and match the Privacy Policy URL
  /// configured in App Store Connect and in the Play Console listing.
  ///
  /// Served from docs/privacy.html via GitHub Pages. Enable Pages on the
  /// repository (Settings > Pages > Deploy from branch: main, folder: /docs)
  /// and verify this URL loads in a browser before submitting for review.
  static const String privacyPolicy =
      'https://hendrikvdkaaden.github.io/studytracker/privacy.html';

  /// Apple's subscription management screen, where users cancel or switch plan.
  static const String _appleManageSubscriptions =
      'https://apps.apple.com/account/subscriptions';

  /// Play's equivalent. Deep-linking to this app's own entry needs the package
  /// name and the product id, which differ per plan, so this opens the
  /// subscription list instead — one tap from the right place either way.
  static const String _playManageSubscriptions =
      'https://play.google.com/store/account/subscriptions';

  /// Subscription management for the store the app was installed from.
  static String get manageSubscriptions => Platform.isIOS
      ? _appleManageSubscriptions
      : _playManageSubscriptions;

  static Future<void> open(String url) async {
    final uri = Uri.parse(url);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Failed to open legal link $url: $e');
    }
  }

  static Future<void> openTermsOfUse() => open(termsOfUse);

  static Future<void> openPrivacyPolicy() => open(privacyPolicy);
}
