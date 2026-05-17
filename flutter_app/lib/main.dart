import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/router.dart';
import 'config/theme.dart';
import 'firebase_options.dart'; // ✅ REQUIRED

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Proper Firebase initialization (VERY IMPORTANT)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ✅ Get GoRouter from Riverpod
    final router = ref.watch(routerProvider);

return MaterialApp.router(
      title: 'SocialApp',
      debugShowCheckedModeBanner: false,

      // ✅ Theme
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.system,

      // ✅ Router
      routerConfig: router,
      );
     } 
}

 