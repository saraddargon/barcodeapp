import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

// The function now requires a BuildContext to be passed in
Future<String> getScanQRA(BuildContext context) async {
  final String? scannedCode = await Navigator.push<String?>(
    context, // The context is now available here
    MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Scan QR Code')),
        body: MobileScanner(
          controller: MobileScannerController(),
          onDetect: (capture) {
            final barcodes = capture.barcodes;
            if (barcodes.isNotEmpty) {
              final String? code = barcodes.first.displayValue;
              if (code != null) {
                // Ensure the context passed to Navigator.pop is the one from the builder
                Navigator.pop(context, code);
              }
            }
          },
        ),
      ),
    ),
  );

  return scannedCode ?? '';
}
