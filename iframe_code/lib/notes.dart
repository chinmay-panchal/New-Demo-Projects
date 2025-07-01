// import 'package:chopper/chopper.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:om_sme_ui/business_logic/connect_accounting_system/accounting_auth_viewmodel.dart';
// import 'package:om_sme_ui/business_logic/connect_accounting_system/select_system_viewmodel.dart';
// import 'package:om_sme_ui/constants/colors.dart';
// import 'package:om_sme_ui/core/apis/accounting_api_service.swagger.dart';
// import 'package:om_sme_ui/core/repository/accounting_auth_repository.dart';
// import 'package:om_sme_ui/presentation/dialogs/accounting_file_sync.dart';
// import 'package:om_sme_ui/presentation/pages/accounting-module/connection_linked_success_dialog.dart';
// import 'package:om_sme_ui/presentation/pages/accounting-module/select_documents_dialog.dart';
// import 'package:provider/provider.dart';

// import '../../core/utils/platform.dart';
// import '../../gen/assets.gen.dart';
// import '../components/outline_button.dart';
// import '../widgets/form/gradient_rounded_button.dart';
// import 'iframe_mobile_dialog.dart';
// import 'iframe_web_dialog.dart';

// class ConnectAccountingSystemDialog extends StatelessWidget {
//   const ConnectAccountingSystemDialog({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return PlatformDetails.isMobileSize(context)
//         ? Padding(
//             padding: const EdgeInsets.only(top: 178),
//             child: BottomSheet(
//                 onClosing: () {},
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16)),
//                 builder: (context) => ChangeNotifierProvider(
//                     create: (context) => SelectSystemViewModel(),
//                     child: const SingleChildScrollView(
//                         child: ConnectAccountingSystemModel()))),
//           )
//         : Dialog(
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             child: Container(
//               constraints: const BoxConstraints(maxHeight: 320, maxWidth: 600),
//               decoration:
//                   BoxDecoration(borderRadius: BorderRadius.circular(16)),
//               child: ChangeNotifierProvider(
//                   create: (context) => SelectSystemViewModel(),
//                   child: const ConnectAccountingSystemModel()),
//             ));
//   }
// }

// class ConnectAccountingSystemModel extends StatelessWidget {
//   const ConnectAccountingSystemModel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "Connect Accounting system",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     fontFamily: 'Montserrat'),
//               ),
//               IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 iconSize: PlatformDetails.isMobileSize(context) ? 32 : 24,
//                 icon: SvgPicture.asset(
//                   Assets.images.svg.icons.close,
//                   height: PlatformDetails.isMobileSize(context) ? 32 : 24,
//                   width: PlatformDetails.isMobileSize(context) ? 32 : 24,
//                   color: PlatformDetails.isMobileSize(context)
//                       ? AppColor.primary
//                       : Colors.black,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         if (PlatformDetails.isMobileSize(context)) const Divider(),
//         const SizedBox(
//           height: 16,
//         ),
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24.0),
//           child: Text(
//             "Select a system to log into",
//             style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//                 fontFamily: 'Montserrat'),
//           ),
//         ),
//         const SizedBox(
//           height: 16,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0),
//           child: PlatformDetails.isMobileSize(context)
//               ? Consumer<SelectSystemViewModel>(
//                   builder: (context, provider, child) => Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.intuit),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: double.maxFinite,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.intuit
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets
//                                     .images.png.logos.intuitQuickbookLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.intuit)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.xero),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: double.maxFinite,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.xero
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets.images.png.logos.xeroLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.xero)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.sage),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: double.maxFinite,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.sage
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets.images.png.logos.sageLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.sage)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                       const SizedBox(
//                         height: 40,
//                       ),
//                       provider.selectedSystemIndex != null
//                           ? GradientRoundedButton(
//                               onPress: () async {
//                                 Navigator.of(context).pop();
//                                 await Future.delayed(
//                                     const Duration(milliseconds: 200));

//                                 showDialog(
//                                   context: context,
//                                   barrierDismissible: false,
//                                   builder: (context) =>
//                                       AccountingSystemSuccessDialog(
//                                     accountingSystem: 'Quickbooks',
//                                     onCancel: () {
//                                       Navigator.of(context).pop();
//                                     },
//                                     onSend: () {
//                                       Navigator.of(context).pop();
//                                     },
//                                   ),
//                                 );
//                               },
//                               enableGradienColor: true,
//                               width: double.maxFinite,
//                               height: 56,
//                               margin: const EdgeInsets.all(0),
//                               padding: const EdgeInsets.all(0),
//                               text: "Login",
//                             )
//                           : SizedBox(
//                               height: 56,
//                               child: OutlineButton(
//                                 width: double.maxFinite,
//                                 color: const Color.fromRGBO(220, 221, 221, 1),
//                                 textColor:
//                                     const Color.fromRGBO(128, 130, 133, 1),
//                                 text: "Login",
//                                 onPressed: () async {
//                                   Navigator.of(context).pop();
//                                   await Future.delayed(
//                                       const Duration(milliseconds: 200));
//                                   if (PlatformDetails.isMobileSize(context) &&
//                                       !kIsWeb) {
//                                     print("mobile platform");

//                                     showModalBottomSheet(
//                                       context: context,
//                                       enableDrag: false,
//                                       isScrollControlled: true,
//                                       shape: const RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.vertical(
//                                             top: Radius.circular(16)),
//                                       ),
//                                       builder: (context) =>
//                                           ChangeNotifierProvider(
//                                         create: (_) => AccountingAuthViewModel(
//                                           AccountingAuthRepository(
//                                             AccountingApiService.create(
//                                               ChopperClient(
//                                                 baseUrl: Uri.parse(
//                                                     "https://identity.xero.com"),
//                                                 services: [], // optional
//                                                 converter:
//                                                     const JsonConverter(),
//                                                 interceptors: [
//                                                   HttpLoggingInterceptor()
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                         child: IframeMobile(
//                                           loginUrl:
//                                               'https://login.xero.com/identity/connect/authorize?response_type=code&client_id=C53FD729E10743DB9B35EE48FB05122B&redirect_uri=https://secure.corporatesmego.qa.oldmutual.co.za&scope=openid profile email accounting.transactions&state=123',
//                                           onSuccess: () {
//                                             Navigator.of(context).pop();
//                                             ScaffoldMessenger.of(context)
//                                                 .showSnackBar(
//                                               const SnackBar(
//                                                   content: Text(
//                                                       "Xero login successful!")),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     );
//                                   } else {
//                                     print("Chrome platform");
//                                     showDialog(
//                                       context: context,
//                                       builder: (context) => Dialog(
//                                         child: SizedBox(
//                                           width: 500,
//                                           height: 600,
//                                           child: IframeWeb(),
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                 },
//                               ),
//                             ),
//                       const SizedBox(
//                         height: 16,
//                       ),
//                       SizedBox(
//                         height: 56,
//                         child: OutlineButton(
//                           width: double.maxFinite,
//                           textColor: Colors.black,
//                           text: "Cancel",
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                           },
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               : Consumer<SelectSystemViewModel>(
//                   builder: (context, provider, child) => Row(
//                     children: [
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.intuit),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: 176,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.intuit
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets
//                                     .images.png.logos.intuitQuickbookLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.intuit)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                       const SizedBox(
//                         width: 8,
//                       ),
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.xero),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: 176,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.xero
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets.images.png.logos.xeroLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.xero)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                       const SizedBox(
//                         width: 8,
//                       ),
//                       GestureDetector(
//                         onTap: () => provider
//                             .selectAccountingSystem(AccountingSystem.sage),
//                         child: Stack(children: [
//                           Container(
//                             height: 100,
//                             width: 176,
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                   color: provider.selectedSystemIndex ==
//                                           AccountingSystem.sage
//                                       ? AppColor.primary
//                                       : Colors.grey),
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Image.asset(
//                                 Assets.images.png.logos.sageLogo.path,
//                               ),
//                             ),
//                           ),
//                           if (provider.selectedSystemIndex ==
//                               AccountingSystem.sage)
//                             Positioned(
//                                 top: 8,
//                                 right: 8,
//                                 child: Image.asset(
//                                   Assets.images.png.roundTick.path,
//                                   height: 24,
//                                   width: 24,
//                                 )),
//                         ]),
//                       ),
//                     ],
//                   ),
//                 ),
//         ),
//         const SizedBox(
//           height: 32,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0),
//           child: PlatformDetails.isMobileSize(context)
//               ? const SizedBox(
//                   height: 16,
//                 )
//               : Consumer<SelectSystemViewModel>(
//                   builder: (context, provider, child) => Row(
//                     mainAxisSize: MainAxisSize.min,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       SizedBox(
//                         height: 56,
//                         child: OutlineButton(
//                           width: 272,
//                           textColor: Colors.black,
//                           text: "Cancel",
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                           },
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 4,
//                       ),
//                       provider.selectedSystemIndex != null
//                           ? GradientRoundedButton(
//                               onPress: () async {
//                                 Navigator.of(context).pop();
//                                 await Future.delayed(
//                                     const Duration(milliseconds: 200));

//                                 showDialog(
//                                   context: context,
//                                   barrierDismissible: false,
//                                   builder: (context) =>
//                                       AccountingSystemSuccessDialog(
//                                     accountingSystem: 'Quickbooks',
//                                     onCancel: () {
//                                       Navigator.of(context).pop();
//                                     },
//                                     onSend: () {
//                                       Navigator.of(context).pop();
//                                     },
//                                   ),
//                                 );
//                               },
//                               enableGradienColor: true,
//                               width: 272,
//                               height: 56,
//                               margin: const EdgeInsets.all(0),
//                               padding: const EdgeInsets.all(0),
//                               text: "Login",
//                             )
//                           : SizedBox(
//                               height: 56,
//                               child: OutlineButton(
//                                 width: 272,
//                                 color: const Color.fromRGBO(220, 221, 221, 1),
//                                 textColor:
//                                     const Color.fromRGBO(128, 130, 133, 1),
//                                 text: "Login",
//                                 onPressed: () async {
//                                   Navigator.of(context).pop();
//                                   await Future.delayed(
//                                       const Duration(milliseconds: 200));
//                                   if (PlatformDetails.isMobileSize(context) &&
//                                       !kIsWeb) {
//                                     print("mobile platform");

//                                     showModalBottomSheet(
//                                       context: context,
//                                       enableDrag: false,
//                                       isScrollControlled: true,
//                                       shape: const RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.vertical(
//                                             top: Radius.circular(16)),
//                                       ),
//                                       builder: (context) =>
//                                           ChangeNotifierProvider(
//                                         create: (_) => AccountingAuthViewModel(
//                                           AccountingAuthRepository(
//                                             AccountingApiService.create(
//                                               ChopperClient(
//                                                 baseUrl: Uri.parse(
//                                                     "https://identity.xero.com"),
//                                                 services: [], // optional
//                                                 converter:
//                                                     const JsonConverter(),
//                                                 interceptors: [
//                                                   HttpLoggingInterceptor()
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                         child: IframeMobile(
//                                           loginUrl:
//                                               'https://login.xero.com/identity/connect/authorize?response_type=code&client_id=C53FD729E10743DB9B35EE48FB05122B&redirect_uri=https://secure.corporatesmego.qa.oldmutual.co.za&scope=openid profile email accounting.transactions&state=123',
//                                           onSuccess: () {
//                                             Navigator.of(context).pop();
//                                             ScaffoldMessenger.of(context)
//                                                 .showSnackBar(
//                                               const SnackBar(
//                                                   content: Text(
//                                                       "Xero login successful!")),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     );
//                                   } else {
//                                     print("Chrome platform");
//                                     showDialog(
//                                       context: context,
//                                       builder: (context) => Dialog(
//                                         child: SizedBox(
//                                           width: 500,
//                                           height: 600,
//                                           child: IframeWeb(),
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                 },
//                               ),
//                             ),
//                     ],
//                   ),
//                 ),
//         ),
//       ],
//     );
//   }
// }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:om_sme_ui/business_logic/connect_accounting_system/accounting_auth_viewmodel.dart';
// import 'package:provider/provider.dart';
// import 'package:webview_flutter/webview_flutter.dart';

// class IframeMobile extends StatefulWidget {
//   final String loginUrl;
//   final VoidCallback? onSuccess;

//   const IframeMobile({super.key, required this.loginUrl, this.onSuccess});

//   @override
//   _IframeMobileState createState() => _IframeMobileState();
// }

// class _IframeMobileState extends State<IframeMobile> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onNavigationRequest: (NavigationRequest request) {
//             final url = request.url;
//             print("NavigationRequest: $url");

//             if (url.startsWith(
//                 "https://secure.corporatesmego.qa.oldmutual.co.za/")) {
//               final uri = Uri.parse(url);
//               final code = uri.queryParameters['code'];
//               if (code != null) {
//                 print("Authorization Code: $code");
//                 _exchangeCode(code);
//                 return NavigationDecision.prevent;
//               }
//             }

//             return NavigationDecision.navigate;
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(widget.loginUrl));
//   }

//   void _exchangeCode(String code) async {
//     final viewModel = context.read<AccountingAuthViewModel>();

//     const clientId = 'C53FD729E10743DB9B35EE48FB05122B';
//     const clientSecret = 'cgJ0oheHUSJDxuJTJaxyTYvUpiprJsGAQTbbs5IIskCqKLSz';
//     const redirectUri = 'https://secure.corporatesmego.qa.oldmutual.co.za';

//     final credentials = base64Encode(utf8.encode('$clientId:$clientSecret'));

//     final success = await viewModel.exchangeCodeForToken(
//       'Basic $credentials',
//       {
//         'grant_type': 'authorization_code',
//         'code': code,
//         'redirect_uri': redirectUri,
//       },
//     );

//     if (success) {
//       final tokenData = viewModel.tokenData;
//       print(" Token exchange successful:");
//       print("Access Token: ${tokenData?['access_token']}");
//       print("Refresh Token: ${tokenData?['refresh_token']}");
//       print("Expires In: ${tokenData?['expires_in']}");
//       print("Token Type: ${tokenData?['token_type']}");

//       if (mounted) {
//         // widget.onSuccess?.call();
//         Future.microtask(() => Navigator.of(context).pop());
//       }
//     } else {
//       print("Token exchange failed.");
//       if (mounted) {
//         Future.microtask(() => Navigator.of(context).pop());
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//       child: SizedBox(
//         height: MediaQuery.of(context).size.height * 0.85,
//         child: WebViewWidget(controller: _controller),
//       ),
//     );
//   }
// }

// working using http:
// // import 'dart:convert';
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:om_sme_ui/business_logic/connect_accounting_system/iframe_auth_viewmodel.dart';
// import 'package:provider/provider.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:http/http.dart' as http;

// class IframeMobile extends StatefulWidget {
//   final String loginUrl;
//   final VoidCallback? onSuccess;

//   const IframeMobile({super.key, required this.loginUrl, this.onSuccess});

//   @override
//   _IframeMobileState createState() => _IframeMobileState();
// }

// class _IframeMobileState extends State<IframeMobile> {
//   late final WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onNavigationRequest: (NavigationRequest request) {
//             final url = request.url;
//             print("NavigationRequest: $url");

//             if (url.startsWith(
//                 "https://secure.corporatesmego.qa.oldmutual.co.za/")) {
//               final uri = Uri.parse(url);
//               final code = uri.queryParameters['code'];
//               if (code != null) {
//                 print("Authorization Code: $code");

//                 // Exchange code for token
//                 exchangeCodeForToken(code).then((tokenData) {
//                   if (tokenData != null) {
//                     print(" Token exchange successful: \n");
//                     print("Access Token: ${tokenData['access_token']} \n");
//                     print("ID Token: ${tokenData['id_token']} \n");
//                     print("Refresh Token: ${tokenData['refresh_token']} \n");
//                     print("Expires In: ${tokenData['expires_in']} \n");
//                     print("Token Type: ${tokenData['token_type']} \n");

//                     if (mounted) {
//                       widget.onSuccess?.call();
//                       Navigator.of(context).pop();
//                     }
//                   } else {
//                     print(" Token exchange failed.");
//                     if (mounted) {
//                       Navigator.of(context).pop();
//                     }
//                   }
//                 });

//                 Navigator.of(context).pop(); // Close the WebView
//                 return NavigationDecision.prevent; // Stop further navigation
//               }
//             }

//             return NavigationDecision.navigate;
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(widget.loginUrl));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
//       child: SizedBox(
//         height: MediaQuery.of(context).size.height * 0.85,
//         child: WebViewWidget(controller: _controller),
//       ),
//     );
//   }

//   Future<Map<String, dynamic>?> exchangeCodeForToken(String code) async {
//     const clientId = 'C53FD729E10743DB9B35EE48FB05122B';
//     const clientSecret = 'cgJ0oheHUSJDxuJTJaxyTYvUpiprJsGAQTbbs5IIskCqKLSz';
//     const redirectUri = 'https://secure.corporatesmego.qa.oldmutual.co.za';

//     final credentials = base64Encode(utf8.encode('$clientId:$clientSecret'));

//     final response = await http.post(
//       Uri.parse('https://identity.xero.com/connect/token'),
//       headers: {
//         'Authorization': 'Basic $credentials',
//         'Content-Type': 'application/x-www-form-urlencoded',
//       },
//       body: {
//         'grant_type': 'authorization_code',
//         'code': code,
//         'redirect_uri': redirectUri,
//       },
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return data;
//     } else {
//       print('Token exchange failed: ${response.statusCode}');
//       print('Response body: ${response.body}');
//       return null;
//     }
//   }
// }

// accounting_viewmodel.dart
// import 'package:flutter/material.dart';
// import 'package:om_sme_ui/core/repository/accounting_auth_repository.dart';

// class AccountingAuthViewModel extends ChangeNotifier {
//   final AccountingAuthRepository repository;

//   bool _isLoading = false;
//   bool get isLoading => _isLoading;

//   Map<String, dynamic>? _tokenData;
//   Map<String, dynamic>? get tokenData => _tokenData;

//   AccountingAuthViewModel(this.repository);

//   Future<bool> exchangeCodeForToken(
//       String authorization, Map<String, dynamic> body) async {
//     _isLoading = true;
//     notifyListeners();

//     final data = await repository.exchangeCodeForToken(
//         authorization: authorization, body: body);

//     _isLoading = false;
//     _tokenData = data;
//     notifyListeners();

//     return data != null;
//   }
// }

// accounting_repository.dart
// import 'package:chopper/chopper.dart';
// import 'package:om_sme_ui/core/apis/accounting_api_service.swagger.dart';

// class AccountingAuthRepository {
//   final AccountingApiService apiService;

//   AccountingAuthRepository(this.apiService);

//   Future<Map<String, dynamic>?> exchangeCodeForToken({
//     required String authorization,
//     required Map<String, dynamic> body,
//   }) async {
//     final Response<Map<String, dynamic>> response =
//         await apiService.exchangeToken(authorization, body);

//     if (response.isSuccessful && response.body != null) {
//       return response.body;
//     } else {
//       // You can handle errors here or throw exceptions
//       return null;
//     }
//   }
// }


// import 'package:chopper/chopper.dart';

// part 'accounting_api_service.swagger.chopper.dart';

// @ChopperApi(baseUrl: '/connect')
// abstract class AccountingApiService extends ChopperService {
//   static AccountingApiService create([ChopperClient? client]) =>
//       _$AccountingApiService(client);

//   @Post(path: '/token')
//   @FactoryConverter(request: FormUrlEncodedConverter.requestFactory)
//   Future<Response<Map<String, dynamic>>> exchangeToken(
//     @Header('Authorization') String authorization,
//     @Body() Map<String, dynamic> body,
//   );
// }

//Generated code

// part of 'accounting_api_service.swagger.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// ignore_for_file: always_put_control_body_on_new_line, always_specify_types, prefer_const_declarations, unnecessary_brace_in_string_interps
// class _$AccountingApiService extends AccountingApiService {
//   _$AccountingApiService([ChopperClient? client]) {
//     if (client == null) return;
//     this.client = client;
//   }

//   @override
//   final definitionType = AccountingApiService;

//   @override
//   Future<Response<Map<String, dynamic>>> exchangeToken(
//     String authorization,
//     Map<String, dynamic> body,
//   ) {
//     final Uri $url = Uri.parse('/connect/token');
//     final Map<String, String> $headers = {
//       'Authorization': authorization,
//     };
//     final $body = body;
//     final Request $request = Request(
//       'POST',
//       $url,
//       client.baseUrl,
//       body: $body,
//       headers: $headers,
//     );
//     return client.send<Map<String, dynamic>, Map<String, dynamic>>(
//       $request,
//       requestConverter: FormUrlEncodedConverter.requestFactory,
//     );
//   }
// }
