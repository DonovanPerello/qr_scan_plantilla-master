import 'package:flutter/material.dart';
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
      onPressed: () {
        print('Botó polsat!');

         //String barcodeScanRes = "https://paucasesnovescifp.cat/";
          String barcodeScanRes = "geo:39.6667135,2.7227483";
        final scanListProvider = Provider.of<ScanListProvider>(context,listen: false);

        scanListProvider.nouScan(barcodeScanRes);
        ScanModel scan = ScanModel(valor: barcodeScanRes);
        launchURL(context, scan);

      },
    );
  }
}
