import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_webservice/places.dart';
import 'package:http/http.dart' as http;

class RiderScreen extends StatefulWidget {
  const RiderScreen({super.key});

  @override
  _RiderScreenState createState() => _RiderScreenState();
}

class _RiderScreenState extends State<RiderScreen> {
  late GoogleMapController mapController;
  LatLng? _currentPosition;
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final List<LatLng> _routeCoords = [];
  final List<Prediction> _startSuggestions = [];
  final List<Prediction> _destinationSuggestions = [];
  bool isStartFieldActive = false;

  final String googleApiKey = "AIzaSyBhdBCmarEgmVUZaAKrXa0bsO6Cax5TWSI"; // 🔹 Add your API Key
  final GoogleMapsPlaces places = GoogleMapsPlaces(apiKey: "AIzaSyBhdBCmarEgmVUZaAKrXa0bsO6Cax5TWSI");

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  /// Get the user's current location
  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) return;
    }

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
      _markers.add(Marker(
        markerId: const MarkerId("current"),
        position: _currentPosition!,
        infoWindow: const InfoWindow(title: "Current Location"),
      ));
    });

    mapController.animateCamera(CameraUpdate.newLatLngZoom(_currentPosition!, 14));
  }

  /// Fetch route from Google Directions API
  Future<void> _getRoute(String start, String destination) async {
    String url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=$start&destination=$destination&key=$googleApiKey";

    final response = await http.get(Uri.parse(url));
    final data = jsonDecode(response.body);

    if (data['routes'].isNotEmpty) {
      setState(() {
        _routeCoords.clear();
        _polylines.clear();

        List steps = data['routes'][0]['legs'][0]['steps'];
        for (var step in steps) {
          _routeCoords.add(LatLng(
              step['start_location']['lat'], step['start_location']['lng']));
          _routeCoords.add(LatLng(
              step['end_location']['lat'], step['end_location']['lng']));
        }

        _polylines.add(Polyline(
          polylineId: const PolylineId("route"),
          color: Colors.blue,
          width: 5,
          points: _routeCoords,
        ));
      });
    }
  }

  /// Fetch autocomplete suggestions
  Future<void> _getSuggestions(String query, bool isStart) async {
    if (query.isEmpty) return;
    PlacesAutocompleteResponse result = await places.autocomplete(query);

    setState(() {
      if (isStart) {
        _startSuggestions.clear();
        _startSuggestions.addAll(result.predictions);
      } else {
        _destinationSuggestions.clear();
        _destinationSuggestions.addAll(result.predictions);
      }
    });
  }

  /// Handle selection of a place
  Future<void> _selectPlace(String placeId, bool isStart) async {
    PlacesDetailsResponse details = await places.getDetailsByPlaceId(placeId);
    
    if (details.result.geometry != null) {
      LatLng latLng = LatLng(
        details.result.geometry!.location.lat,
        details.result.geometry!.location.lng,
      );

      setState(() {
        _markers.add(Marker(
          markerId: MarkerId(isStart ? "start" : "destination"),
          position: latLng,
          infoWindow: InfoWindow(title: details.result.name),
        ));
        
        if (isStart) {
          _startController.text = details.result.name;
          _startSuggestions.clear();
        } else {
          _destinationController.text = details.result.name;
          _destinationSuggestions.clear();
        }
      });

      mapController.animateCamera(CameraUpdate.newLatLngZoom(latLng, 14));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Google Maps - Search & Route')),
      body: Stack(
        children: [
          _currentPosition == null
              ? const Center(child: CircularProgressIndicator()) // 🔹 Show loader before map loads
              : GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _currentPosition!,
                    zoom: 14.0,
                  ),
                  mapType: MapType.normal,
                  onMapCreated: (controller) => mapController = controller,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  markers: _markers,
                  polylines: _polylines,
                ),

          // 🔹 Search Input Fields
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: Column(
              children: [
                // 🔹 Start Location Search Field
                TextField(
                  controller: _startController,
                  decoration: const InputDecoration(
                    hintText: "Enter start location",
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    isStartFieldActive = true;
                    _getSuggestions(value, true);
                  },
                ),

                // 🔹 Show suggestions for Start location
                if (_startSuggestions.isNotEmpty)
                  Container(
                    height: 150,
                    color: Colors.white,
                    child: ListView.builder(
                      itemCount: _startSuggestions.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(_startSuggestions[index].description!),
                          onTap: () {
                            _selectPlace(_startSuggestions[index].placeId!, true);
                          },
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 5),

                // 🔹 Destination Location Search Field
                TextField(
                  controller: _destinationController,
                  decoration: const InputDecoration(
                    hintText: "Enter destination",
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    isStartFieldActive = false;
                    _getSuggestions(value, false);
                  },
                ),

                // 🔹 Show suggestions for Destination location
                if (_destinationSuggestions.isNotEmpty)
                  Container(
                    height: 150,
                    color: Colors.white,
                    child: ListView.builder(
                      itemCount: _destinationSuggestions.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(_destinationSuggestions[index].description!),
                          onTap: () {
                            _selectPlace(_destinationSuggestions[index].placeId!, false);
                          },
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 5),

                // 🔹 Route Button
                ElevatedButton(
                  onPressed: () {
                    if (_startController.text.isNotEmpty &&
                        _destinationController.text.isNotEmpty) {
                      _getRoute(_startController.text, _destinationController.text);
                    }
                  },
                  child: const Text("Show Route"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
