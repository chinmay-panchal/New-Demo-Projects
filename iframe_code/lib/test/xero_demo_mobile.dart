import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class IframeMobilePage extends StatefulWidget {
  @override
  _IframeMobilePageState createState() => _IframeMobilePageState();
}

class _IframeMobilePageState extends State<IframeMobilePage> {
  late final WebViewController _controller;

  final String loginUrl =
      'https://login.xero.com/identity/connect/authorize?response_type=code&client_id=C53FD729E10743DB9B35EE48FB05122B&redirect_uri=http://localhost&scope=openid profile email accounting.transactions&state=123';

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            if (url.startsWith("http://localhost")) {
              final uri = Uri.parse(url);
              final code = uri.queryParameters['code'];
              if (code != null) {
                print("Authorization Code: $code");
                Navigator.of(context).pop(); // Close the bottom sheet
              }
            }
          },
        ),
      );
  }

  void _openLoginSheet() {
    _controller.loadRequest(Uri.parse(loginUrl));

    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isScrollControlled: true, // To allow full-screen height if needed
      builder: (context) {
        return ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.85,
            child: WebViewWidget(controller: _controller),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login with WebView")),
      body: Center(
        child: ElevatedButton(
          onPressed: _openLoginSheet,
          child: Text("Login"),
        ),
      ),
    );
  }
}
