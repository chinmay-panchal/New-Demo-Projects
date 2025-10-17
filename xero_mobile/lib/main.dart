import 'package:flutter/material.dart';
import 'package:xero_mobile/iframe_mobile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xero Login Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xero Home'),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => IframeMobile(
                loginUrl:
                    'https://login.xero.com/identity/connect/authorize?response_type=code&client_id=C53FD729E10743DB9B35EE48FB05122B&redirect_uri=https://secure.corporatesmego.qa.oldmutual.co.za&scope=accounting.contacts accounting.settings accounting.reports.read files accounting.attachments accounting.journals.read accounting.transactions accounting.budgets.read accounting.reports.tenninetynine.read offline_access&state=123',
                onSuccess: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Login Successful!')),
                  );
                },
              ),
            ));
          },
          child: const Text('Login to Xero'),
        ),
      ),
    );
  }
}
