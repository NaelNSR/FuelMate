import 'package:flutter/material.dart';

import 'models/vehicle.dart';
import 'pages/calculator_page.dart';
import 'pages/vehicles_page.dart';

void main() {
  runApp(const FuelMateApp());
}

class FuelMateApp extends StatelessWidget {
  const FuelMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FuelMate',

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.orange,

        colorScheme: const ColorScheme.dark(
          primary: Colors.orange,
          secondary: Colors.orange,
          surface: Color(0xFF222222),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentPage = 0;

  List<Vehicle> vehicles = [];

  int? selectedVehicleIndex;

  void addVehicle(Vehicle vehicle) {
    setState(() {
      vehicles.add(vehicle);

      if (selectedVehicleIndex == null) {
        selectedVehicleIndex = vehicles.length - 1;
      }
    });
  }

  void deleteVehicle(int index) {
    setState(() {
      vehicles.removeAt(index);

      if (vehicles.isEmpty) {
        selectedVehicleIndex = null;
      } else if (selectedVehicleIndex == index) {
        selectedVehicleIndex = 0;
      } else if (selectedVehicleIndex != null &&
          selectedVehicleIndex! > index) {
        selectedVehicleIndex =
            selectedVehicleIndex! - 1;
      }
    });
  }

  void changeSelectedVehicle(int? index) {
    setState(() {
      selectedVehicleIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_gas_station,
              color: Colors.orange,
            ),
            SizedBox(width: 10),
            Text(
              'FuelMate',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: currentPage == 0
          ? CalculatorPage(
        vehicles: vehicles,
        selectedVehicleIndex: selectedVehicleIndex,
        onVehicleChanged: changeSelectedVehicle,
      )
          : VehiclesPage(
        vehicles: vehicles,
        addVehicle: addVehicle,
        deleteVehicle: deleteVehicle,
      ),

      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF222222),
        indicatorColor: Colors.orange.withValues(alpha: 0.2),
        selectedIndex: currentPage,

        onDestinationSelected: (index) {
          setState(() {
            currentPage = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Calculator',
          ),

          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car),
            label: 'My Vehicles',
          ),
        ],
      ),
    );
  }
}