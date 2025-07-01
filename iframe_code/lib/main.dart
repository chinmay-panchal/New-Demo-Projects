import 'package:flutter/material.dart';
import 'package:iframe_code/home_page.dart';
import 'package:iframe_code/xero_auth.dart';
import 'package:iframe_code/test/xero_login_page.dart';
import 'package:url_strategy/url_strategy.dart';
// import 'xero_demo_mobile.dart';

void main() {
  setPathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}
