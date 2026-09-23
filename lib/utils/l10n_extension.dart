import 'dart:io';

import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

export '../l10n/app_localizations.dart';

extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

/// Strings that name the store the app was installed from.
///
/// Each of these exists twice in the ARB — an App Store wording and a Google
/// Play one — because "manage in your Apple ID settings" is actively wrong
/// advice on a Play install. Picking here rather than at the call sites keeps
/// the branch in one place.
extension StoreL10nExtension on AppLocalizations {
  /// "Version X is ready in the App Store." / "… on Google Play."
  String updateAvailableMessageForStore(String version) => Platform.isIOS
      ? updateAvailableMessage(version)
      : updateAvailableMessagePlay(version);

  /// Paywall small print naming where the subscription renews.
  String get paywallDisclaimerTextForStore =>
      Platform.isIOS ? paywallDisclaimerText : paywallDisclaimerTextPlay;

  /// Profile row explaining where to manage the subscription.
  String get profileManageSubscriptionForStore =>
      Platform.isIOS ? profileManageSubscription : profileManageSubscriptionPlay;
}
