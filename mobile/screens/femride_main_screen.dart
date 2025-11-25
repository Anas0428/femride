import 'package:femride/services/supabase_service.dart';
import 'package:femride/utils/location_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FemRideMainScreen extends StatefulWidget {
  const FemRideMainScreen({super.key});

  @override
  FemRideMainScreenState createState() => FemRideMainScreenState();
}

class FemRideMainScreenState extends State<FemRideMainScreen> {
  GoogleMapController? _mapController;
  LatLng? _currentLocation;
  LatLng? _selectedDestination;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  int? _fare;
  
  @override
  void initState() {
    super.initState();
    LocationService.checkLocationPermission();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    LatLng? location = await LocationService.getCurrentLocation();
    if (location != null) {
      setState(() {
        _currentLocation = location;
      });
      // Animate camera to current location
      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(location, 14.0),
      );
    }
  }

  void _onCameraMove(CameraPosition position) {
    setState(() {
      _selectedDestination = position.target;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FemRide')),
      body: _currentLocation == null
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: CameraPosition(target: _currentLocation!, zoom: 14.0),
              onMapCreated: (controller) {
                _mapController = controller;
              },
              myLocationEnabled: true,
              onCameraMove: _onCameraMove,
              markers: _markers,
              polylines: _polylines,
            ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_fare != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Fare: \$${(_fare! / 100).toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          FloatingActionButton.extended(
            onPressed: () async {
              if (_selectedDestination != null && _currentLocation != null) {
                _fare = await SupabaseService.calculateFare(_currentLocation!, _selectedDestination!);
                setState(() {});
              }
            },
            label: const Text('Confirm Destination'),
            icon: const Icon(Icons.check),
          ),
        ],
      ),
    );
  }
}
