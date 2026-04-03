import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';


class ScannerScreen extends StatefulWidget {
  @override
  _ScannerScreenState createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool isScanned = false;

  // Dummy product mapping
  String getProductName(String code) {
    if (code.startsWith("8")) return "LED Bulb";
    if (code.startsWith("2")) return "Tube Light";
    if (code.startsWith("3")) return "Fan";
    if (code.startsWith("4")) return "A C";
    if (code.startsWith("5")) return "Toaster";
    return "Unknown Product";
  }

  void handleScan(String code) {
    if (isScanned) return;

    isScanned = true;

    int lastDigit = int.tryParse(code[code.length - 1]) ?? 0;

    String status =
    lastDigit % 2 == 0 ? " Valid" : " Invalid";

    String productName = getProductName(code);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Scan Result"),
        content: Text(
          "Product: $productName\nCode: $code\nStatus: $status",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              isScanned = false;
            },
            child: Text("Scan Again"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Barcode Scanner")),
      body: Container(
        color: Colors.white60,
        child: Column(
          children: [
            SizedBox(height: 150,),
            Text("SCAN THE CODE",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, ),),
            SizedBox(height: 20,),
            Center(
              child: Container(
                height: 340,
                width: 340,
                color: Colors.black,
                child: MobileScanner(
                  onDetect: (barcodeCapture) {
                    final List<Barcode> barcodes = barcodeCapture.barcodes;

                    for (final barcode in barcodes) {
                      final String? code = barcode.rawValue;

                      if (code != null) {
                        handleScan(code);
                        break; // avoid multiple scans
                      }
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}