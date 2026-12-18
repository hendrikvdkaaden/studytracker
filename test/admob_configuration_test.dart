import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:deadly/services/ad_service.dart';

/// AdMob's two Android identifiers live in different files -- the app ID in
/// the manifest, the rewarded unit id in AdService -- and the SDK fails at
/// runtime if they belong to different AdMob apps. Nothing in the build
/// catches that, and a rewarded ad is easy to miss when testing by hand, so
/// the pairing is asserted here instead.
///
/// The publisher id is the digits between 'ca-app-pub-' and the separator: it
/// is the account, and it is shared by every app and unit underneath it.
String? _publisherId(String identifier) {
  final match =
      RegExp(r'^ca-app-pub-(\d+)[~/]\d+$').firstMatch(identifier.trim());
  return match?.group(1);
}

/// Google's own test publisher. Any id under it serves test ads.
const String _testPublisher = '3940256099942544';

String _manifestAppId() {
  final manifest = File('android/app/src/main/AndroidManifest.xml');
  final content = manifest.readAsStringSync();
  final match = RegExp(
    r'com\.google\.android\.gms\.ads\.APPLICATION_ID"\s*\n?\s*android:value="([^"]+)"',
  ).firstMatch(content);
  expect(
    match,
    isNotNull,
    reason: 'The AdMob APPLICATION_ID meta-data is missing from the Android '
        'manifest. The SDK crashes on launch without it.',
  );
  return match!.group(1)!;
}

String _liveRewardedAndroid() {
  final source = File('lib/services/ad_service.dart').readAsStringSync();
  final match = RegExp(
    r"_liveRewardedAndroid\s*=\s*'([^']*)'",
  ).firstMatch(source);
  expect(match, isNotNull,
      reason: 'AdService._liveRewardedAndroid could not be found.');
  return match!.group(1)!;
}

void main() {
  test('a debug run never reaches a live ad unit', () {
    expect(
      AdService.useTestAds,
      isTrue,
      reason: 'Clicking a live ad while testing by hand can get the AdMob '
          'account suspended, so a non-release run must always use test ads.',
    );
  });

  test('a release build serves live ads unless USE_TEST_ADS is set', () {
    final source = File('lib/services/ad_service.dart').readAsStringSync();
    expect(
      source,
      contains("useTestAds =\n      !kReleaseMode || "
          "bool.fromEnvironment('USE_TEST_ADS');"),
      reason: 'Test ads pay nothing, so a release may only get them from an '
          'explicit --dart-define=USE_TEST_ADS=true, never from the default.',
    );
  });

  test('the Android AdMob app id is a well-formed app id', () {
    final appId = _manifestAppId();
    expect(
      _publisherId(appId),
      isNotNull,
      reason: 'The manifest APPLICATION_ID "$appId" is not a valid AdMob app '
          "id. An app id looks like ca-app-pub-<publisher>~<app>, with a '~' "
          "-- a '/' means an ad unit id was pasted in by mistake.",
    );
  });

  test('the live Android rewarded unit is either unset or well-formed', () {
    final unit = _liveRewardedAndroid();
    if (unit.isEmpty) return; // Not registered in AdMob yet; the app falls
    // back to the test unit, which is the documented state.
    expect(
      _publisherId(unit),
      isNotNull,
      reason: 'AdService._liveRewardedAndroid "$unit" is not a valid ad unit '
          "id. A unit id looks like ca-app-pub-<publisher>/<unit>, with a '/' "
          "-- a '~' means an app id was pasted in by mistake.",
    );
  });

  test('a live Android unit belongs to the same AdMob app as the manifest', () {
    final unit = _liveRewardedAndroid();
    if (unit.isEmpty) return;

    final appPublisher = _publisherId(_manifestAppId());
    expect(
      _publisherId(unit),
      appPublisher,
      reason: 'The live Android rewarded unit and the manifest APPLICATION_ID '
          'belong to different AdMob publishers, so every ad request will '
          'fail. Both must come from the same AdMob app.',
    );
  });

  test('a live Android unit is not paired with the test app id', () {
    final unit = _liveRewardedAndroid();
    if (unit.isEmpty) return;

    expect(
      _publisherId(_manifestAppId()),
      isNot(_testPublisher),
      reason: 'A live rewarded unit is configured, but the manifest still '
          "carries Google's test APPLICATION_ID. Live ads will not serve "
          'until the manifest points at the real AdMob app.',
    );
  });
}
