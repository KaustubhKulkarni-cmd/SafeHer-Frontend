import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:safeher/screens/login_screen.dart';
import 'package:safeher/services/fcm_service.dart';

import 'theme/app_theme.dart';
import 'main_shell.dart';

// Global theme notifier
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

// Handle background messages
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (!kIsWeb) {
    await Firebase.initializeApp();
    print("Handling background message: ${message.messageId}");
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Only initialize Firebase on Android/iOS where it's configured
  if (!kIsWeb) {
    try {
      // Initialize Firebase
      await Firebase.initializeApp();

      // Set up background message handler
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // Request notification permission
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // Get FCM token and register with backend
      final fcmToken = await messaging.getToken();
      if (fcmToken != null) {
        print("FCM Token: $fcmToken");
        // Register token with backend using the hardcoded test UID
        registerFcmToken("gZjd2nm5MKPF20xJll9srBfoVao1", fcmToken);
      }

      // Listen for token refresh
      messaging.onTokenRefresh.listen((newToken) {
        registerFcmToken("gZjd2nm5MKPF20xJll9srBfoVao1", newToken);
      });

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print("Foreground message: ${message.notification?.title}");
      });
    } catch (e) {
      print("Firebase initialization error: $e");
    }
  }

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));
  runApp(const SafeHerApp());
}

class SafeHerApp extends StatelessWidget {
  const SafeHerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'SafeHer AI',
          debugShowCheckedModeBanner: false,
          theme: appTheme,
          darkTheme: appDarkTheme,
          themeMode: currentMode,
          home: LoginScreen(),
        );
      },
    );
  }
}
