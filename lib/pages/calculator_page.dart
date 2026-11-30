import 'package:flutter/material.dart';
import '../models/vehicle.dart';
import '../widgets/custom_text_field.dart';

class CalculatorPage extends StatefulWidget {
  final List<Vehicle> vehicles;
  final int? selectedVehicleIndex;
  final Function(int?) onVehicleChanged;

  const CalculatorPage({
    super.key,
    required this.vehicles,
    required this.selectedVehicleIndex,
    required this.onVehicleChanged,
  });

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final distanceController = TextEditingController();
  final priceController = TextEditingController();

  String tripType = 'One way';

  double? fuelResult;
  double? costResult;
  double? kilometerResult;

  @override
  void dispose() {
    distanceController.dispose();
    priceController.dispose();
    super.dispose();
  }

  void calculateTrip() {
    if (widget.vehicles.isEmpty ||
        widget.selectedVehicleIndex == null) {
      showMessage('Please add and select a vehicle first.');
      return;
    }

    double? distance =
    double.tryParse(distanceController.text);

    double? price =
    double.tryParse(priceController.text);

    if (distance == null || distance <= 0) {
      showMessage('Please enter a valid distance.');
      return;
    }

    if (price == null || price <= 0) {
      showMessage('Please enter a valid fuel price.');
      return;
    }

    Vehicle vehicle =
    widget.vehicles[widget.selectedVehicleIndex!];

    double totalDistance =
    tripType == 'Round trip' ? distance * 2 : distance;

    double fuelTanks =
        totalDistance / vehicle.distancePer20Liters;

    double fuel = fuelTanks * 20;

    double totalCost = fuelTanks * price;

    double costPerKm = totalCost / totalDistance;

    setState(() {
      fuelResult = fuel;
      costResult = totalCost;
      kilometerResult = costPerKm;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget resultRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget resultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF202020),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.orange),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Trip Results',
              style: TextStyle(
                color: Colors.orange,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 12),

          resultRow(
            'Fuel Required',
            '${fuelResult!.toStringAsFixed(2)} L',
          ),

          const Divider(color: Colors.white24),

          resultRow(
            'Total Trip Cost',
            '\$${costResult!.toStringAsFixed(2)}',
          ),

          const Divider(color: Colors.white24),

          resultRow(
            'Cost per Kilometer',
            '\$${kilometerResult!.toStringAsFixed(3)}',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=1200&q=80',
          ),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Color(0xCC000000),
            BlendMode.darken,
          ),
        ),
      ),

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_gas_station,
                  color: Colors.orange,
                  size: 32,
                ),
                SizedBox(width: 10),
                Text(
                  'FuelMate',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),

            const Text(
              'Plan your trip. Calculate your fuel.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 28),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.directions_car,
                  color: Colors.orange,
                  size: 22,
                ),
                SizedBox(width: 8),
                Text(
                  'Select Vehicle',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            const SizedBox(height: 8),

            DropdownButtonFormField<int>(
              value: widget.selectedVehicleIndex,
              hint: const Text('Choose your vehicle'),
              decoration: const InputDecoration(
                filled: true,
                fillColor: Color(0xDD202020),
              ),
              items: List.generate(
                widget.vehicles.length,
                    (index) {
                  return DropdownMenuItem<int>(
                    value: index,
                    child: Text(widget.vehicles[index].name),
                  );
                },
              ),
              onChanged: (value) {
                widget.onVehicleChanged(value);

                setState(() {
                  fuelResult = null;
                  costResult = null;
                  kilometerResult = null;
                });
              },
            ),

            if (widget.selectedVehicleIndex != null &&
                widget.vehicles.isNotEmpty) ...[
              const SizedBox(height: 10),

              Text(
                'Distance per 20 liters: '
                    '${widget.vehicles[widget.selectedVehicleIndex!].distancePer20Liters} km',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],

            const SizedBox(height: 22),

            CustomTextField(
              controller: distanceController,
              label: 'Trip Distance',
              hint: 'Enter distance',
              suffix: 'km',
              icon: Icons.route,
              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),

            const SizedBox(height: 18),

            CustomTextField(
              controller: priceController,
              label: 'Fuel Price',
              hint: 'Enter price per 20 liters',
              suffix: 'USD / 20 L',
              icon: Icons.local_gas_station,
              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),

            const SizedBox(height: 22),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.alt_route,
                  color: Colors.orange,
                  size: 22,
                ),
                SizedBox(width: 8),
                Text(
                  'Trip Type',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            RadioListTile<String>(
              title: const Text('One-way'),
              value: 'One-way',
              groupValue: tripType,
              activeColor: Colors.orange,
              contentPadding: EdgeInsets.zero,
              onChanged: (value) {
                setState(() {
                  tripType = value!;
                  fuelResult = null;
                  costResult = null;
                  kilometerResult = null;
                });
              },
            ),

            RadioListTile<String>(
              title: const Text('Round trip'),
              value: 'Round trip',
              groupValue: tripType,
              activeColor: Colors.orange,
              contentPadding: EdgeInsets.zero,
              onChanged: (value) {
                setState(() {
                  tripType = value!;
                  fuelResult = null;
                  costResult = null;
                  kilometerResult = null;
                });
              },
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: calculateTrip,
                icon: const Icon(Icons.calculate),
                label: const Text(
                  'Calculate Trip',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (fuelResult != null) resultCard(),
          ],
        ),
      ),
    );
  }
}