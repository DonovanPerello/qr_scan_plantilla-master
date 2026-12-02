import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () async {
        bool fet = false;
  final String? barcodeScanRes = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (ctx) => Scaffold(
        body: MobileScanner(
          onDetect: (capture) {
            if (fet || capture.barcodes.isEmpty) return;
            final code = capture.barcodes.first.rawValue;
            if (code != null) {
              fet = true;
              Navigator.pop(ctx, code);
            }
          },
        ),
      ),
    ),
  );

  if (barcodeScanRes == null) return;

  final scanListProvider = Provider.of<ScanListProvider>(context, listen: false);
  final nouScan = await scanListProvider.nouScan(barcodeScanRes);
  launchURL(context, nouScan);
      },
    );
  }
}
