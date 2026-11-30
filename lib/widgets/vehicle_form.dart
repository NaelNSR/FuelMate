import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import 'custom_text_field.dart';

class VehicleForm extends StatefulWidget {
  const VehicleForm({super.key});

  @override
  State<VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends State<VehicleForm> {
  final nameController = TextEditingController();
  final consumptionController = TextEditingController();

  String fuelType = 'Petrol';
  String vehicleSize = 'Medium';

  @override
  void dispose() {
    nameController.dispose();
    consumptionController.dispose();
    super.dispose();
  }

  void saveVehicle() {
    String name = nameController.text.trim();
    double? distance =
    double.tryParse(consumptionController.text);

    if (name.isEmpty) {
      showMessage('Please enter a vehicle name.');
      return;
    }

    if (distance == null || distance <= 0) {
      showMessage('Please enter a valid distance.');
      return;
    }

    Vehicle vehicle = Vehicle(
      name: name,
      fuelType: fuelType,
      size: vehicleSize,
      distancePer20Liters: distance,
    );

    Navigator.pop(context, vehicle);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Vehicle'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(
              Icons.directions_car,
              size: 55,
              color: Colors.orange,
            ),

            const SizedBox(height: 15),

            const Text(
              'Vehicle Information',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            CustomTextField(
              controller: nameController,
              label: 'Vehicle Name',
              hint: 'e.g. My Infiniti',
              icon: Icons.directions_car,
            ),

            const SizedBox(height: 20),

            const Text(
              'Fuel Type',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: fuelType,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Color(0xFF242424),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Petrol',
                  child: Text('Petrol'),
                ),
                DropdownMenuItem(
                  value: 'Diesel',
                  child: Text('Diesel'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    fuelType = value;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Vehicle Size',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            RadioListTile<String>(
              title: const Text('Small'),
              value: 'Small',
              groupValue: vehicleSize,
              activeColor: Colors.orange,
              onChanged: (value) {
                setState(() {
                  vehicleSize = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Medium'),
              value: 'Medium',
              groupValue: vehicleSize,
              activeColor: Colors.orange,
              onChanged: (value) {
                setState(() {
                  vehicleSize = value!;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Large'),
              value: 'Large',
              groupValue: vehicleSize,
              activeColor: Colors.orange,
              onChanged: (value) {
                setState(() {
                  vehicleSize = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: consumptionController,
              label: 'Distance per 20 Liters',
              hint: 'e.g. 200',
              suffix: 'km',
              icon: Icons.speed,
              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: saveVehicle,
                icon: const Icon(Icons.save),
                label: const Text('Save Vehicle'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}