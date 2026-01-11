import 'package:flutter/material.dart';
import 'map_page.dart'; // Add this import

class VehicleSelectionPage extends StatefulWidget {
  const VehicleSelectionPage({super.key});

  @override
  _VehicleSelectionPageState createState() => _VehicleSelectionPageState();
}

class _VehicleSelectionPageState extends State<VehicleSelectionPage> {
  String? _selectedVehicle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Vehicle Type'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS5lFtkp8LN4iAQTYcd6eYCDLFu7bRF2B6PpA&s',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 400),
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(
                  (0.9 * 255).toInt(),
                ), // Semi-transparent for readability
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha((0.3 * 255).toInt()),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Choose Your EV Type',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  RadioListTile<String>(
                    title: const Text('Two Wheeler'),
                    value: 'Two Wheeler',
                    groupValue: _selectedVehicle,
                    onChanged: (value) =>
                        setState(() => _selectedVehicle = value),
                    secondary: const Icon(
                      Icons.two_wheeler,
                      color: Colors.green,
                    ),
                    activeColor: Colors.green,
                  ),
                  RadioListTile<String>(
                    title: const Text('Four Wheeler'),
                    value: 'Four Wheeler',
                    groupValue: _selectedVehicle,
                    onChanged: (value) =>
                        setState(() => _selectedVehicle = value),
                    secondary: const Icon(
                      Icons.directions_car,
                      color: Colors.green,
                    ),
                    activeColor: Colors.green,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _selectedVehicle != null
                        ? () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MapPage(),
                            ),
                          )
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                    ),
                    child: const Text('Confirm Selection'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
