/// Tickets opened or shared into TravelBuddy (WAL-01; Abhishek, 31-Dec-2026:
/// "if I have tickets, boarding passes etc in my phone ... either way when
/// Lina is asked to produce a ticket she must be able to").
///
/// Neither store lets an app search the phone's photos, files or mail on its
/// own, so the traveler hands a ticket over: "Share" or "Open in" from Mail,
/// Files, Photos or a browser.  The phone's own code (MainActivity.kt,
/// SceneDelegate.swift) copies it into the app's temporary folder - a PDF's
/// first page drawn as a picture by the phone itself (Android PdfRenderer,
/// iOS PDFKit) - and this side opens the Wallet's add screen with it.
library;

import 'dart:async';

import 'package:flutter/services.dart';

abstract class IncomingTickets {
  /// Pictures waiting to be added, oldest first; each is handed out once.
  Future<List<String>> take();

  /// Fires when a new one arrives while the app is open.
  Stream<void> get arrived;
}

class PhoneIncomingTickets implements IncomingTickets {
  static const _channel = MethodChannel('travelbuddy/incoming');
  final _arrived = StreamController<void>.broadcast();

  PhoneIncomingTickets() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'arrived') _arrived.add(null);
    });
  }

  @override
  Future<List<String>> take() async {
    try {
      final got = await _channel.invokeListMethod<String>('take');
      return got ?? const [];
    } on Object {
      return const []; // An older build, or a phone without the channel.
    }
  }

  @override
  Stream<void> get arrived => _arrived.stream;
}

/// Replaceable in tests; null until the app starts.
IncomingTickets? incomingTickets;
