// import 'dart:async';

// ignore_for_file: constant_identifier_names

import 'dart:developer';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter_plus/webview_flutter_plus.dart';

String _dialogMessage = "Loading...";

var _icon = Image.asset(
  'assets/double_ring_loading_io.gif',
  package: 'main_library',
);

enum ProgressDialogType { Normal, Download }

ProgressDialogType _progressDialogType = ProgressDialogType.Normal;
double _progress = 0.0;

bool _isShowing = false;

class ProgressDialog {
  late BuildContext _buildContext;
  late BuildContext _context;
  late MyDialog _dialog;

  ProgressDialog(
      BuildContext buildContext, ProgressDialogType progressDialogType) {
    _buildContext = buildContext;

    _progressDialogType = progressDialogType;
  }

  void setMessage(String mess) {
    _dialogMessage = mess;
    debugPrint("ProgressDialog message changed: $mess");
  }

  void changeIcon(Image icon) {
    _icon = icon;
    debugPrint("Icon changed: $icon");
  }

  void update({required double progress, required String message}) {
    debugPrint("ProgressDialog message changed: ");
    if (_progressDialogType == ProgressDialogType.Download) {
      debugPrint("Old Progress: $_progress, New Progress: $progress");
      _progress = progress;
    }
    debugPrint("Old message: $_dialogMessage, New Message: $message");
    _dialogMessage = message;
    _dialog.update();
  }

  bool isShowing() {
    return _isShowing;
  }

  void hide() {
    _isShowing = false;
    Navigator.of(_context).pop();
    log('ProgressDialog dismissed');
  }

  void show() {
    _dialog = MyDialog();
    _isShowing = true;
    log('ProgressDialog shown');
    showDialog<dynamic>(
      context: _buildContext,
      barrierDismissible: false,
      builder: (BuildContext context) {
        _context = context;
        return Dialog(
          insetAnimationCurve: Curves.easeInOut,
          insetAnimationDuration: const Duration(milliseconds: 100),
          elevation: 10.0,
          insetPadding: EdgeInsets.only(
            left: Get.width / 3,
            right: Get.width / 3,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialog,
            ],
          ),
        );
      },
    );
  }
}

class MyDialog extends StatefulWidget {
  final ValueNotifier<int> _updates = ValueNotifier<int>(0);

  MyDialog({super.key});

  void update() {
    _updates.value++;
  }

  @override
  MyDialogState createState() => MyDialogState();
}

class MyDialogState extends State<MyDialog> {
  void changeState() {
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    _isShowing = false;
  }

  // final Completer<WebViewController> _controller =
  //     Completer<WebViewController>();
  // WebViewPlusController _controller;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget._updates,
    builder: _buildContent,
  );

  Widget _buildContent(BuildContext context, Widget? child) {
    return SizedBox(
      height: 100.0,
      width: 100.0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // const SizedBox(width: 15.0),
          SizedBox(
            width: 60.0,
            // child: WebViewPlus(
            //   initialUrl: 'assets/image_loader.html',
            //   onWebViewCreated: (controller) {
            //     this._controller = controller;
            //   },
            //   onPageFinished: (url) {
            //     // _controller.getHeight().then((double height) {
            //     //   print("Height: " + height.toString());
            //     //   setState(() {
            //     //     _height = height;
            //     //   });
            //     // });
            //   },
            //   javascriptMode: JavascriptMode.unrestricted,
            // ),

            // WebView(
            //   initialUrl: 'assets/image_loader.html',
            //   javascriptMode: JavascriptMode.unrestricted,
            //   onWebViewCreated: (WebViewController webViewController) {
            //     _controller.complete(webViewController);
            //   },
            // ),
            child: _icon,
          ),
          // const SizedBox(width: 15.0),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 4,
            ),
            child: _progressDialogType == ProgressDialogType.Normal
                ? Text(
                    _dialogMessage,
                    textAlign: TextAlign.center,
                    style: Get.textTheme.titleMedium,
                  )
                : Stack(
                    children: <Widget>[
                      Positioned(
                        child: Text(
                          _dialogMessage, //+ "\n$_progress/100",
                          textAlign: TextAlign.center,
                          style: Get.textTheme.titleMedium,
                        ),
                        // top: 35.0,
                      ),
                      // Positioned(
                      //   child: Text(
                      //     "$_progress/100",
                      //     style: Get.textTheme.titleMedium,
                      //   ),
                      //   bottom: 15.0,
                      //   right: 15.0,
                      // ),
                    ],
                  ),
          )
        ],
      ),
    );
  }
}

class MessageBox {
  BuildContext buildContext;
  String message = " ", title = " ";

  MessageBox(this.buildContext, this.message, this.title);

  void show() {
    _showDialog();
  }

  void _showDialog() {
    showDialog<void>(
      context: buildContext,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text(title),
          actions: [
            TextButton(
              child: const Text('Ok'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
          content: SizedBox(
            height: 45.0,
            child: Center(
              child: Row(
                children: [
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: Colors.black, fontSize: 18.0),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
