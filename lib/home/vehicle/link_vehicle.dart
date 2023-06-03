import 'dart:developer';

import 'package:flutter/material.dart';
import 'dart:io';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../styles/styles.dart';


class LinkVehicleScreen extends StatefulWidget {
  const LinkVehicleScreen({Key? key}) : super(key: key);

  @override
  State<LinkVehicleScreen> createState() => _LinkVehicleScreenState();
}

class _LinkVehicleScreenState extends State<LinkVehicleScreen> {

  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            _buildQrView(context),
            Positioned(
              left: 10.w - 20,
              child: Container(
                height: 100,
                width: 80.w,
                padding: const EdgeInsets.all(20),
                margin : const EdgeInsets.all(20),
                color: primary9,
                child: Text(
                  'SCAN RESULT : ${result?.code}'
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = MediaQuery.of(context).size.width - 80;

    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 60,
          borderWidth: 10,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
      });
      if (result!.code!.startsWith('http://safewent.com/sos-call/')){
        controller.stopCamera();
        Navigator.of(context).pop(result!.code!.substring(29));
        // Navigator.push(context, MaterialPageRoute(builder: (context) => ScanDetailsScreen(qrcodeID: result!.code!.substring(29))));
      }
      // log('====================');
      // log(result!.code!);
      // log('====================');
    });
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Permission Not Granted')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
