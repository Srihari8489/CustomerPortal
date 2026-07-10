import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/app/dashboard.dart';
import 'package:customerportal/views/auth/view/loginUI.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppEntry extends StatelessWidget {
  const AppEntry({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    // 🔄 Loading
    if (appState.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // ❌ Not logged in
    if (!appState.isLoggedIn) {
      return const Loginui();
    }

    // ✅ Logged in
    return const DashboardUi();
  }
}
