
import 'package:flutter/material.dart';

class Vehicle {
  String name;
  String fuelType;
  double consumption;
  Vehicle(this.name,this.fuelType,this.consumption);
}
class VehiclesPage extends StatefulWidget {
  final List<Vehicle> vehicles;
  const VehiclesPage({required this.vehicles, super.key});

  @override
  State<VehiclesPage> createState() => _VehiclesPageState();
}
class _VehiclesPageState extends State<VehiclesPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController consumptionController = TextEditingController();
  String fuelType ='Petrol';

  void addVehicle() {
    try {
      String name=nameController.text.trim();
      double consumption= double.parse(consumptionController.text);
      if (name=='' || consumption <= 0) {
        throw Exception('Please enter valid information');
      }
      setState(() {
        widget.vehicles.add(Vehicle(name,fuelType,consumption));
      });
      nameController.clear();
      consumptionController.clear();
      Navigator.pop(context);
    }
    catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }
  void openAddVehicle() {
    fuelType = 'Petrol';
    showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: const Text('Add Vehicle'), content: Column(mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(hintText: 'Vehicle name',),),
              const SizedBox(height: 15),
              TextField(controller: consumptionController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(hintText: 'Distance per 20 liters (km)',),),

              const SizedBox(height: 15),

              DropdownMenu<String>(
                width: 220,
                initialSelection: fuelType,
                onSelected: (value) {fuelType = value!;},
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'Petrol', label: 'Petrol',),
                  DropdownMenuEntry(value: 'Diesel', label: 'Diesel',),
                ],),
            ],),

          actions: [
            TextButton(onPressed: () {Navigator.pop(context);},
              child: const Text('Cancel'),),
            ElevatedButton(onPressed: addVehicle, child: const Text('Add'),),
          ],);
      },);
  }
  @override
  void dispose() {
    nameController.dispose();
    consumptionController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('My Vehicles'), centerTitle: true,),
      body: Column(
        children: [
          Expanded(
            child: widget.vehicles.isEmpty
                ? const Center(
              child: Text(
                'No vehicles added yet',
                style: TextStyle(fontSize: 18),),)
                : ListView.builder(itemCount: widget.vehicles.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(leading: const Icon(Icons.directions_car, color: Colors.orange,),
                    title: Text(widget.vehicles[index].name),
                    subtitle: Text(
                      '${widget.vehicles[index].fuelType} | ${widget.vehicles[index].consumption} km / 20 L',
                    ),

                    trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.orange,),
                      onPressed: () {
                        setState(() {
                          widget.vehicles.removeAt(index);});
                      },),),
                );
              },),),

          Padding(padding: const EdgeInsets.all(16), child: SizedBox(width: double.infinity,
              child: ElevatedButton.icon(onPressed: openAddVehicle, icon: const Icon(Icons.add), label: const Text('Add Vehicle'),),),),
        ],),
    );
  }
}
