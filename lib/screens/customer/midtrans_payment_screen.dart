import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MidtransPaymentScreen extends StatefulWidget {
  final String paymentUrl;

  const MidtransPaymentScreen({
    super.key,
    required this.paymentUrl,
  });

  @override
  State<MidtransPaymentScreen> createState() =>
      _MidtransPaymentScreenState();
}

class _MidtransPaymentScreenState
    extends State<MidtransPaymentScreen> {

  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(
        JavaScriptMode.unrestricted,
      )
      ..setNavigationDelegate(

        NavigationDelegate(

          onNavigationRequest: (request) {

            debugPrint(
              "URL => ${request.url}",
            );

            if (
                request.url.contains(
                    "transaction_status=settlement") ||
                request.url.contains(
                    "status_code=200")
            ) {

              Navigator.pop(
                context,
                true,
              );

              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(
        Uri.parse(
          widget.paymentUrl,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pembayaran",
        ),
      ),
      body: WebViewWidget(
        controller: controller,
      ),
    );
  }
}