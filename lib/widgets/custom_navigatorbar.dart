import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/ui_provider.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final uIProvider =Provider.of<UIProvider>(context);

    final currentIndex = uIProvider.selectedMenuOpt;
    return BottomNavigationBar(
      onTap: (int i) => uIProvider.selectedMenuOpt = i,
        elevation: 0,
        currentIndex: currentIndex,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.map),
            label: 'Mapa',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.compass_calibration),
            label: 'Direccions',
          )
        ]);
  }
}
