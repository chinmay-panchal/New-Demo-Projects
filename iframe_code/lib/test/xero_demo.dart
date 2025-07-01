import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uni_links/uni_links.dart';
import 'dart:async';

// 👇 Conditional import
// import 'Platform/xero_launcher_stub.dart'
// if (dart.library.html) 'Platform/xero_launcher_web.dart';

class XeroLogin extends StatefulWidget {
  const XeroLogin({super.key});

  @override
  XeroLoginState createState() => XeroLoginState();
}

class XeroLoginState extends State<XeroLogin> {
  final String clientId = 'C53FD729E10743DB9B35EE48FB05122B';

  // final String webRedirectUri = 'http://localhost:64220';
  final String webRedirectUri =
      'https://c697-2405-201-2003-c008-d52f-7909-dcf3-39bf.ngrok-free.app';
  final String mobileRedirectUri = 'com.myapp:/oauth-callback';
  final String scopes = 'openid profile email accounting.transactions';

  String? authCode;
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      final uri = Uri.base;
      setState(() {
        authCode = uri.queryParameters['code'];
      });
    } else {
      _initUniLinks();
    }
  }

  Future<void> _initUniLinks() async {
    try {
      _sub = uriLinkStream.listen((Uri? uri) {
        if (uri != null && uri.queryParameters.containsKey('code')) {
          setState(() {
            authCode = uri.queryParameters['code'];
          });
        }
      });
    } catch (e) {
      print('Error initializing uni_links: $e');
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  void launchXeroLogin() async {
    final redirectUri = kIsWeb ? webRedirectUri : mobileRedirectUri;

    final authUrl = Uri.https('login.xero.com', '/identity/connect/authorize', {
      'response_type': 'code',
      'client_id': clientId,
      'redirect_uri': redirectUri,
      'scope': scopes,
      'state': '123',
    }).toString();

    if (kIsWeb) {
      print("k is web");
      // redirectToXero(authUrl);
    } else {
      if (await canLaunchUrl(Uri.parse(authUrl))) {
        await launchUrl(Uri.parse(authUrl),
            mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $authUrl';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xero OAuth')),
      body: Center(
        child: authCode != null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Authorization Code:'),
                  SelectableText(authCode!),
                ],
              )
            : ElevatedButton(
                onPressed: launchXeroLogin,
                child: const Text("Login with Xero"),
              ),
      ),
    );
  }
}
