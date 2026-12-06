import 'package:flutter/material.dart';
import 'vehiclespage.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  List<Vehicle> vehicles = [];
  Vehicle? selectedVehicle;
  final TextEditingController distanceController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  String tripType = 'One-way';
  String result = '';

  void calculate() {
    try {
      double distance = double.parse(distanceController.text);
      double price = double.parse(priceController.text);
      if (selectedVehicle == null) {
        throw Exception('Please select a vehicle');
      }
      if (distance <= 0 || price <= 0){
        throw Exception('Enter valid distance and price');
      }
      double totalDistance = distance;
      if (tripType == 'Round trip') {
        totalDistance = distance * 2;
      }
      double fuel = (totalDistance / selectedVehicle!.consumption) * 20;
      double totalCost =(totalDistance / selectedVehicle!.consumption) * price;
      double costPerKm =totalCost / totalDistance;
      setState((){
        result = 'Fuel Required: ${fuel.toStringAsFixed(2)} L\n'
            'Total Cost: \$${totalCost.toStringAsFixed(2)}\n'
            'Cost per KM: \$${costPerKm.toStringAsFixed(2)}';
      });}
    catch (ex) {
      setState(() {
        result = ex.toString();
      });}
  }

  void openVehicles() async {
    await Navigator.push(context,
      MaterialPageRoute(builder: (context) => VehiclesPage(vehicles: vehicles),),);

    setState(() {
      if (selectedVehicle != null && !vehicles.contains(selectedVehicle)) {
        selectedVehicle = null;
      }});
  }
  @override
  void dispose() {
    distanceController.dispose();
    priceController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('FuelMate'), centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.directions_car), onPressed: openVehicles,),],),
      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(20),
          child: Column(children: [
            const Icon(Icons.directions_car,size: 65,color: Colors.orange,),
            const SizedBox(height: 10),
            const Text('Trip Calculator', style: TextStyle(color: Colors.orange, fontSize: 26, fontWeight: FontWeight.bold,),),
            const SizedBox(height: 25),
              const Row(children: [Icon(Icons.directions_car, color: Colors.orange), SizedBox(width: 10),
                Text('Select Vehicle', style: TextStyle(color: Colors.white, fontSize: 17),),],),
            const SizedBox(height: 10),

              DropdownMenu<Vehicle>(width: 320, hintText: 'Choose your vehicle', onSelected: (vehicle) {
                  setState(() {
                    selectedVehicle = vehicle;
                    result = '';
                  });
                },
                dropdownMenuEntries: vehicles.map((vehicle) {
                  return DropdownMenuEntry(value: vehicle, label: vehicle.name,);
                }).toList(),
              ),
            const SizedBox(height: 20),
              const Row(
                children: [Icon(Icons.route, color: Colors.orange), SizedBox(width: 10),
                  Text('Trip Distance (KM)', style: TextStyle(color: Colors.white, fontSize: 17),),],),
              const SizedBox(height: 10),
              TextField(controller: distanceController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(
                  hintText: 'Enter distance', border: OutlineInputBorder(),),),

              const SizedBox(height: 20),
              const Row(
                children: [Icon(Icons.local_gas_station, color: Colors.orange), SizedBox(width: 10),
                  Text('Fuel Price (per 20 liters)', style: TextStyle(color: Colors.white, fontSize: 17),),],),

              const SizedBox(height: 10),
              TextField(controller: priceController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(
                  hintText: 'Enter fuel price in USD',border: OutlineInputBorder(),),
              ),
              const SizedBox(height: 20),
              const Row(
                children: [Icon(Icons.swap_horiz, color: Colors.orange), SizedBox(width: 10),
                  Text('Trip Type', style: TextStyle(color: Colors.white, fontSize: 17),),],),

              RadioListTile<String>(title: const Text('One-way'), value: 'One-way', groupValue: tripType, activeColor: Colors.orange, onChanged: (value) {
                  setState(() {
                    tripType = value!;
                  });
                  },),

              RadioListTile<String>(title: const Text('Round trip'), value: 'Round trip', groupValue: tripType, activeColor: Colors.orange,
                onChanged: (value) {
                  setState(() {
                    tripType = value!;});
                },),

              const SizedBox(height: 15),
              SizedBox(width: double.infinity, child: ElevatedButton(onPressed: calculate, child: const Text('Calculate'),),),
              const SizedBox(height: 20),

              if (result != '')
                Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF252525), borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.orange),),
                  child: Text(result, style: const TextStyle(color: Colors.white, fontSize: 17,
                    ),),),
            ],),),
      ),
    );}
}
