// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'client.dart';
import 'core/app_config.dart';
import 'core/theme.dart';
import 'features/chat/chat_screen.dart';
import 'features/chats/chats_screen.dart';
import 'features/feed/feed_screen.dart';
import 'features/scan/new_scan_screen.dart';
import 'features/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: PhishGuardApp()));
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, _) => const ChatsScreen()),
    GoRoute(path: '/scan', builder: (_, _) => const NewScanScreen()),
    GoRoute(
      path: '/chat/:id',
      builder: (_, s) => ChatScreen(caseId: int.parse(s.pathParameters['id']!)),
    ),
    GoRoute(path: '/feed', builder: (_, _) => const FeedScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
  ],
);

class PhishGuardApp extends StatelessWidget {
  const PhishGuardApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: kAppName,
    theme: buildAppTheme(Brightness.light),
    darkTheme: buildAppTheme(Brightness.dark),
    themeMode: ThemeMode.system,
    routerConfig: _router,
  );
}
