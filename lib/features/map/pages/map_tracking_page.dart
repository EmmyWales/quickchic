// import 'package:flutter/material.dart';
// import 'package:mapbox_gl/mapbox_gl.dart';
// import '../../../../core/constants/app_colors.dart';

// class MapTrackingPage extends StatefulWidget {
//   const MapTrackingPage({super.key});

//   @override
//   State<MapTrackingPage> createState() => _MapTrackingPageState();
// }

// class _MapTrackingPageState extends State<MapTrackingPage> {
//   late MapboxMapController mapController;

//   void _onMapCreated(MapboxMapController controller) {
//     mapController = controller;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Track Delivery"),
//         backgroundColor: AppColors.primary,
//       ),
//       body: MapboxMap(
//         accessToken: "YOUR_MAPBOX_ACCESS_TOKEN",
//         onMapCreated: _onMapCreated,
//         initialCameraPosition: const CameraPosition(
//           target: LatLng(51.509865, -0.118092), // London default
//           zoom: 12.0,
//         ),
//       ),
//     );
//   }
// }
