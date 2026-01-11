import 'package:flutter/material.dart';
import 'login_page.dart';
import 'user_details_page.dart';
import 'vehicle_selection_page.dart';

class MenuPage extends StatelessWidget {
  final String userEmail; // Accept email as parameter

  const MenuPage({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EV Charge Station')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('User Details'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => UserDetailsPage(userEmail: userEmail),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.directions_car),
              title: const Text('Two Wheeler or Four Wheeler'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VehicleSelectionPage(),
                ),
              ),
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Welcome to EV Charge Station!\nUse the menu to navigate.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 50),
        ),
      ),
    );
  }
}
