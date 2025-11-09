import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
//(account number, routing number, bank name, branch, and account holder’s name).
class MyQRCodeGenerator extends ConsumerStatefulWidget {

  
  const MyQRCodeGenerator({super.key});

  @override
  ConsumerState<MyQRCodeGenerator> createState() => _MyQRCodeGenerator();
}

class _MyQRCodeGenerator extends ConsumerState<MyQRCodeGenerator> {
  final String accountNumber = '00460310051866';
  final String routingNumber = '12345678';
  final String bankName = 'MTB';
  

  @override
  Widget build(BuildContext context) {
    // Creating the data string
    String qrData = "Name: $accountNumber\nAccount: $routingNumber\nMobile: $bankName";
    print('nadia is in here');

    return Scaffold(
      appBar: AppBar(title: const Text("QR Code Generator")),
      body: Center(
        child: QrImageView(
          data: qrData,
          version: QrVersions.auto,
          size: 250.0,
          gapless: false,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
    );
  }
}

