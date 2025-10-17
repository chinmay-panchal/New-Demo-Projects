import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;

class IframeMobile extends StatefulWidget {
  final String loginUrl;
  final VoidCallback? onSuccess;

  const IframeMobile({super.key, required this.loginUrl, this.onSuccess});

  @override
  _IframeMobileState createState() => _IframeMobileState();
}
//hello

class _IframeMobileState extends State<IframeMobile> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url;
            print("NavigationRequest: $url");

            if (url.startsWith(
                "https://secure.corporatesmego.qa.oldmutual.co.za/")) {
              final uri = Uri.parse(url);
              final code = uri.queryParameters['code'];
              if (code != null) {
                print("Authorization Code: $code");

                // Exchange code for token
                // exchangeCodeForToken(code).then((tokenData) {
                //   if (tokenData != null) {
                //     print(" Token exchange successful: \n");
                //     print("Access Token: ${tokenData['access_token']} \n");
                //     print("ID Token: ${tokenData['id_token']} \n");
                //     print("Refresh Token: ${tokenData['refresh_token']} \n");
                //     print("Expires In: ${tokenData['expires_in']} \n");
                //     print("Token Type: ${tokenData['token_type']} \n");

                //     if (mounted) {
                //       widget.onSuccess?.call();
                //       Navigator.of(context).pop();
                //     }
                //   } else {
                //     print(" Token exchange failed.");
                //     if (mounted) {
                //       Navigator.of(context).pop();
                //     }
                //   }
                // });

                Navigator.of(context).pop(); // Close the WebView
                return NavigationDecision.prevent; // Stop further navigation
              }
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.loginUrl));
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        child: WebViewWidget(controller: _controller),
      ),
    );
  }

  Future<Map<String, dynamic>?> exchangeCodeForToken(String code) async {
    const clientId = 'C53FD729E10743DB9B35EE48FB05122B';
    const clientSecret = 'cgJ0oheHUSJDxuJTJaxyTYvUpiprJsGAQTbbs5IIskCqKLSz';
    const redirectUri = 'https://secure.corporatesmego.qa.oldmutual.co.za';

    final credentials = base64Encode(utf8.encode('$clientId:$clientSecret'));

    final response = await http.post(
      Uri.parse('https://identity.xero.com/connect/token'),
      headers: {
        'Authorization': 'Basic $credentials',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'grant_type': 'authorization_code',
        'code': code,
        'redirect_uri': redirectUri,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data;
    } else {
      print('Token exchange failed: ${response.statusCode}');
      print('Response body: ${response.body}');
      return null;
    }
  }
}
