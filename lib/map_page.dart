import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  _MapPageState createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();
  LatLng? _source;
  LatLng? _destination;
  List<LatLng> _routePoints = [];
  bool _isLoadingRoute = false;

  // ⚠️ Replace this with your real OpenRouteService API key
  final String _apiKey = 'YOUR_REAL_API_KEY_HERE';

  void _onMapTap(TapPosition tapPosition, LatLng point) {
    setState(() {
      if (_source == null) {
        _source = point;
      } else if (_destination == null) {
        _destination = point;
      } else {
        // Reset when both points are already set
        _source = point;
        _destination = null;
        _routePoints = [];
      }
    });
  }

  Future<void> _findRoute() async {
    if (_source == null || _destination == null) return;

    setState(() => _isLoadingRoute = true);

    final url = Uri.parse(
      'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$_apiKey&start=${_source!.longitude},${_source!.latitude}&end=${_destination!.longitude},${_destination!.latitude}',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        final coordinates =
            data['features'][0]['geometry']['coordinates'] as List;

        final List<LatLng> route = coordinates
            .map((coord) => LatLng(coord[1], coord[0]))
            .toList();

        setState(() {
          _routePoints = route;
        });

        // Move camera to route center
        if (route.isNotEmpty) {
          _mapController.move(route[route.length ~/ 2], 12.0);
        }
      } else if (response.statusCode == 401) {
        _showError('Invalid API Key. Please check your OpenRouteService key.');
      } else {
        _showError(
          'Failed to fetch route (status ${response.statusCode}). Try again later.',
        );
      }
    } catch (e) {
      _showError('Network error: ${e.toString()}');
    } finally {
      setState(() => _isLoadingRoute = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _clearRoute() {
    setState(() {
      _source = null;
      _destination = null;
      _routePoints = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EV Charge Stations Map'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(37.7749, -122.4194), // Default center
              initialZoom: 10.0,
              onTap: (tapPosition, point) => _onMapTap(tapPosition, point),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.evcs',
              ),
              if (_source != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _source!,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.blue,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              if (_destination != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _destination!,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              if (_routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _routePoints,
                      color: Colors.green,
                      strokeWidth: 4.0,
                    ),
                  ],
                ),
            ],
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              children: [
                if (_source != null && _destination != null)
                  ElevatedButton(
                    onPressed: _isLoadingRoute ? null : _findRoute,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                    ),
                    child: _isLoadingRoute
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Find Route'),
                  ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _clearRoute,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                  ),
                  child: const Text('Clear'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
