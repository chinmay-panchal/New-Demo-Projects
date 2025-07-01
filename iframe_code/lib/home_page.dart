import 'package:flutter/material.dart';
import 'package:iframe_code/xero_auth.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? access_token;
  String? authorization_code;

  void _showXeroLoginSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return XeroAuth(
          loginUrl:
              'https://login.xero.com/identity/connect/authorize?response_type=code&client_id=C53FD729E10743DB9B35EE48FB05122B&redirect_uri=https://secure.corporatesmego.qa.oldmutual.co.za&scope=openid profile email accounting.transactions&state=123',
          onSuccess: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Xero login successful')),
            );
          },
          onAuthSuccess: (authCode, accessToken) {
            setState(() {
              authorization_code = authCode;
              access_token = accessToken;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Auth code: ${authorization_code ?? 'Not available'}"),
              const SizedBox(height: 8),
              SelectableText(
                  "Access Token: ${access_token ?? 'Not available'}"),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showXeroLoginSheet(context),
        label: const Text('Login to Xero'),
        icon: const Icon(Icons.login),
      ),
    );
  }
}
