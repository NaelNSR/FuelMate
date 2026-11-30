import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../widgets/vehicle_form.dart';

class VehiclesPage extends StatelessWidget {
  final List<Vehicle> vehicles;
  final Function(Vehicle) addVehicle;
  final Function(int) deleteVehicle;

  const VehiclesPage({
    super.key,
    required this.vehicles,
    required this.addVehicle,
    required this.deleteVehicle,
  });

  Future<void> openVehicleForm(BuildContext context) async {
    Vehicle? vehicle = await Navigator.push<Vehicle>(
      context,
      MaterialPageRoute(
        builder: (context) => const VehicleForm(),
      ),
    );

    if (vehicle != null) {
      addVehicle(vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'My Vehicles',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Manage your saved vehicles',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () => openVehicleForm(context),
              icon: const Icon(Icons.add),
              label: const Text('Add New Vehicle'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: vehicles.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.directions_car_outlined,
                    size: 65,
                    color: Colors.white38,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No vehicles added yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: vehicles.length,
              itemBuilder: (context, index) {
                Vehicle vehicle = vehicles[index];

                return Card(
                  color: const Color(0xFF242424),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF39302A),
                      child: Icon(
                        Icons.directions_car,
                        color: Colors.orange,
                      ),
                    ),

                    title: Text(
                      vehicle.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      '${vehicle.fuelType} • ${vehicle.size}\n'
                          '${vehicle.distancePer20Liters} km per 20 L',
                    ),

                    isThreeLine: true,

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        deleteVehicle(index);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}