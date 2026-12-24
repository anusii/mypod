/// MyPod - orchestrate the primary login widget.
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
/// Authors: Tony Chen

library;

import 'package:material_ui/material_ui.dart';
import 'package:solidui/solidui.dart';

import 'package:mypod/app_scaffold.dart';
import 'package:mypod/constants/app.dart';

// This widget is the root of the application. On startup it will
// call upon [SolidLogin] to connect to the user's Pod stored within the user's
// data vault on their chosen Solid server.

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return SolidThemeApp(
      // We can manually turn off the debug banner. It is turned
      // off automatically for a `flutter --release`.

      debugShowCheckedModeBanner: false,

      title: appTitle,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF007AFF),
        ),
        useMaterial3: true,
      ),

      // 20261224 gjw Login is not required to start. On a device that has
      // never logged in to a Pod from MyPod, start straight in: a new account
      // can be created without one. Once a Pod has been used, a session that
      // cannot be restored stops at the login page, whose close button still
      // goes into the app. solidui 2.3 now keeps the Pod login record and
      // decides the start-up (skipLogin unset).

      home: SolidLogin(
        // 20261224 gjw Names MyPod's folder on the Pod and its Pod login
        // record. Without it solidpod named the folder from the app's name,
        // and the Android label was wrongly todopod, so on Android MyPod's
        // notes went into TodoPod's todopod/ folder. The label is now mypod.

        appDirectory: 'mypod',
        title: appTitle.replaceAll(' - ', '\n'),
        image: const AssetImage('assets/images/app_image.jpg'),
        logo: const AssetImage('assets/images/app_icon.png'),
        link: 'https://github.com/anusii/mypod',
        clientId: clientId,
        redirectUris: redirectUris,
        postLogoutRedirectUris: postLogoutRedirectUris,
        child: appScaffold,
      ),
    );
  }
}
