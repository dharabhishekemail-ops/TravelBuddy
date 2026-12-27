/// Lina's live session is built from the action declarations the server
/// keeps in worker/src/app_tools.json (WP-11): the app only names the
/// actions it has, so a modified app cannot change their descriptions.  This
/// test keeps that file equal to the app's real declarations.  After changing
/// an action, regenerate it with
///   UPDATE_TOOL_FIXTURE=1 flutter test test/core/tool_declarations_fixture_test.dart
/// then run the server's tests (cd worker && npm test) and redeploy it.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart' show WalletBook;

import '../helpers.dart';

class _NoPhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String cardId) async => cardId;
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

void main() {
  test('the server checks exactly the declarations the app sends', () async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    final actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: await currentSettings(),
      childCards: await ChildCardBook.load(photos: _NoPhotos()),
      wallet: await WalletBook.load(photos: _NoPhotos()),
      guide: await GuideProfile.load(),
    );
    final text =
        '${const JsonEncoder.withIndent('  ').convert(actions.toolDeclarations())}\n';
    final file = File('../worker/src/app_tools.json');
    if (Platform.environment['UPDATE_TOOL_FIXTURE'] == '1') {
      file.writeAsStringSync(text);
    }
    expect(
      file.readAsStringSync(),
      text,
      reason:
          'worker/src/app_tools.json is out of date: regenerate it '
          '(see the top of this file) and run the server tests',
    );
  });
}
