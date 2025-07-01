import 'dart:ui' as ui;
import 'dart:html';
import 'package:flutter/material.dart';
import 'dart:html' as html;

class IframeDemo extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => MyWidget();
}

class MyWidget extends State<IframeDemo> {
  late String _url;
  late IFrameElement _iframeElement;
  bool _showIframe = false;

  @override
  void initState() {
    super.initState();
    _url =
        'https://login.xero.com/identity/user/login?ReturnUrl=%2Fidentity%2Fconnect%2Fauthorize%2Fcallback%3Fresponse_type%3Dcode%26client_id%3DC53FD729E10743DB9B35EE48FB05122B%26redirect_uri%3Dhttp%253A%252F%252Flocalhost%26scope%3Dopenid';

    _iframeElement = IFrameElement()
      ..src = _url
      ..id = 'iframe'
      ..style.border = 'none';

    // Register the iframe element
    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      'iframeElement',
      (int viewId) => _iframeElement,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _showIframe
            ? SizedBox(
                height: 400,
                width: 400,
                child: HtmlElementView(viewType: 'iframeElement'),
              )
            : ElevatedButton(
                onPressed: () {
                  setState(() {
                    _showIframe = true;
                  });
                  // openXeroLogin();
                },
                child: const Text("Login"),
              ),
      ),
    );
  }

  void openXeroLogin() {
    final url = Uri.encodeFull(
        'https://login.xero.com/identity/user/login?ReturnUrl=%2Fidentity%2Fconnect%2Fauthorize%2Fcallback%3Fresponse_type%3Dcode%26client_id%3DYOUR_CLIENT_ID%26redirect_uri%3Dhttp%3A%2F%2Flocalhost%2Fcallback%26scope%3Dopenid');
    html.window.open(url, '_blank');
  }
}
