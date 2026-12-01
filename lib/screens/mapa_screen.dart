import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qr_scan/models/scan_model.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({Key? key}) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
    Completer<GoogleMapController> _controller = Completer();
  @override
  Widget build(BuildContext context) {
     
    final ScanModel scan = 
    ModalRoute.of(context)!.settings.arguments as ScanModel;

    final CameraPosition _puntInicial = CameraPosition(
    target: scan.getLating(),
    zoom: 17,
    tilt: 50,
  );

  Set<Marker> markers = new Set<Marker>();
  markers.add(new Marker(
    markerId: MarkerId('id1'),
    position: scan.getLating()
  ));

    return  Scaffold(
      appBar: AppBar(title: Text(scan.getLating().toString()),),
      body:  GoogleMap(
        myLocationButtonEnabled: true,
        markers: markers,
        mapType: MapType.satellite,
        initialCameraPosition: _puntInicial,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      ),
    );
  }
}
