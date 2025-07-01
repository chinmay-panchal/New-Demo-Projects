// import 'dart:html' as html;
// import 'package:flutter/material.dart';

// class XeroLoginPage extends StatefulWidget {
//   @override
//   State<XeroLoginPage> createState() => _XeroLoginPageState();
// }

// class _XeroLoginPageState extends State<XeroLoginPage> {
//   final String clientId = 'C53FD729E10743DB9B35EE48FB05122B';
//   final String redirectUri =
//       'http://localhost:64220'; // must match registered URI
//   final String scopes = 'openid profile email accounting.transactions';

//   String? authCode;
//   String? error;

//   @override
//   void initState() {
//     super.initState();

//     Future.microtask(() {
//       final uri = Uri.base;
//       final code = uri.queryParameters['code'];
//       final err = uri.queryParameters['error'];

//       if (err != null) {
//         print("Xero error: $err");
//         setState(() => error = err);
//         return;
//       }

//       if (code != null) {
//         print("Received auth code: $code");
//         setState(() => authCode = code);
//       } else {
//         print("No auth code found in redirect.");
//       }
//     });
//   }

//   void loginWithXero() {
//     final authUrl = Uri.https('login.xero.com', '/identity/connect/authorize', {
//       'response_type': 'code',
//       'client_id': clientId,
//       'redirect_uri': redirectUri,
//       'scope': scopes,
//       'state': 'xyz123', // Optional: use for CSRF protection
//     });

//     html.window.location.href = authUrl.toString();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Xero OAuth2 Web Login")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (error != null)
//               Text("Error: $error", style: TextStyle(color: Colors.red)),
//             if (authCode != null)
//               SelectableText("Authorization Code:\n$authCode"),
//             if (authCode == null && error == null)
//               ElevatedButton(
//                 onPressed: loginWithXero,
//                 child: Text("Login with Xero"),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
