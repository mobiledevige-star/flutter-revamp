import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitbizcreditsapp/features/auth/views/pages/login_page.dart';
import 'package:gitbizcreditsapp/features/auth/views/pages/signup_page.dart';
import 'core/utils/flutter_flow_util.dart';
import 'features/home/landingpage/view/home_page.dart';

/// Global navigator key for accessing navigation state from anywhere
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Main entry point for the application
void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

/// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GetBiz Credit',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFF266AE1),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Register route observer for YouTube player
      navigatorObservers: [routeObserver],
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/login': (context) => LoginPage(
              onDashboardNavigate: () => Navigator.pushReplacementNamed(context, '/'),
              onForgotPassword: () {}, // TODO: Implement forgot password functionality
              onCreateAccount: () => Navigator.pushNamed(context, '/signup'),
            ),
        '/signup': (context) => SignupPage(
              onDashboardNavigate: () => Navigator.pushReplacementNamed(context, '/'),
              onForgotPassword: () {}, // TODO: Implement forgot password functionality
              onCreateAccount: () => Navigator.pushNamed(context, '/login'),
            ),
      },
    );
  }
}
