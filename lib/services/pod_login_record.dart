/// MyPod - remember that MyPod has been used with a Pod on this device.
///
/// Copyright (C) 2026, Software Innovation Institute, ANU.
///
/// Licensed under the GNU General Public License, Version 3 (the "License").
///
/// License: https://opensource.org/license/gpl-3-0.
//
// This program is free software: you can redistribute it and/or modify it under
// the terms of the GNU General Public License as published by the Free Software
// Foundation, either version 3 of the License, or (at your option) any later
// version.
//
// This program is distributed in the hope that it will be useful, but WITHOUT
// ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
// FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
// details.
//
// You should have received a copy of the GNU General Public License along with
// this program. If not, see <https://opensource.org/license/gpl-3-0>.
///
/// Authors: Graham Williams

library;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:solidpod/solidpod.dart' show isUserLoggedIn;

/// Whether this device has ever been logged in to a Pod from MyPod.
///
/// 20261224 gjw Decides the start-up. Never logged in, MyPod goes straight
/// into the app, where a new account can be created. Logged in before, and
/// the saved session still good, solidui restores it and goes straight into
/// the app with the Pod. Logged in before but not now, the login page is
/// shown.
///
/// solidpod's stored WebID cannot be the record: logging out deletes it, so
/// a deliberate logout would look like a device that had never seen a Pod.
/// The record is kept apart, as a device preference, and is never cleared.

class PodLoginRecord {
  PodLoginRecord._();

  static const String _key = 'mypod.podLoginSeen';

  /// Whether a Pod login has been recorded. A preference that cannot be read
  /// answers false, which starts the app rather than stopping at a login page.

  static Future<bool> seen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_key) ?? false;
    } on Object catch (e) {
      debugPrint('[PodLoginRecord] could not read the record: $e');
      return false;
    }
  }

  /// Record that MyPod is logged in to a Pod.

  static Future<void> note() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_key) != true) await prefs.setBool(_key, true);
    } on Object catch (e) {
      debugPrint('[PodLoginRecord] could not save the record: $e');
    }
  }
}

/// Shows [child], recording a Pod login when there is one.
///
/// 20261224 gjw SolidLogin builds its child afresh after each login, so this
/// runs at start-up and again after a login from within the app.

class PodLoginRecorder extends StatefulWidget {
  const PodLoginRecorder({super.key, required this.child});

  final Widget child;

  @override
  State<PodLoginRecorder> createState() => _PodLoginRecorderState();
}

class _PodLoginRecorderState extends State<PodLoginRecorder> {
  @override
  void initState() {
    super.initState();
    _record();
  }

  Future<void> _record() async {
    try {
      if (await isUserLoggedIn()) await PodLoginRecord.note();
    } on Object catch (e) {
      debugPrint('[PodLoginRecorder] login state unknown: $e');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
