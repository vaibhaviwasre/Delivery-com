import 'package:address_screen/address_screen.dart';
import 'package:address_screen/screen11.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'Delivery Vehicle Selector',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: VehicleOptionSelector(),
    );
  }
}

class VehicleOptionSelector extends StatefulWidget {
  @override
  _VehicleOptionSelectorState createState() => _VehicleOptionSelectorState();
}



class _VehicleOptionSelectorState extends State<VehicleOptionSelector> {
  // List of vehicle options with description and price
  final List<Map<String, dynamic>> vehicleOptions = [
    {'type': 'Boy', 'icon': '👦', 'description': 'Lightweight and quick', 'price': '₹50'},
    {'type': 'Bike', 'icon': '🚲', 'description': 'Quick and lightweight', 'price': '₹100'},
    {'type': 'Mini Truck', 'icon': '🚐', 'description': 'Small load carrier', 'price': '₹150'},
    {'type': 'Medium Truck', 'icon': '🚚', 'description': 'For medium-sized loads', 'price': '₹250'},
    {'type': 'Large Truck', 'icon': '🚛', 'description': 'For heavy and large loads', 'price': '₹400'},
  ];
   
  // Track the selected vehicle type
  String? selectedVehicle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Select Vehicle for Delivery",
        style: GoogleFonts.poppins(fontSize: 22,fontWeight: FontWeight.w500,color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Choose vehicle type for delivery:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: vehicleOptions.length,
              itemBuilder: (context, index) {
                final vehicle = vehicleOptions[index];
                final isSelected = selectedVehicle == vehicle['type'];

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedVehicle = vehicle['type'];
                    });
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(
                        color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Text(
                            vehicle['icon'],
                            style: const TextStyle(fontSize: 40),
                          ),
                          const SizedBox(width: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vehicle['type'],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                vehicle['description'],
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            vehicle['price'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (selectedVehicle != null) {
                  // Navigate to AddressScreen and show confirmation message
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PaymentOptionsScreen(),
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("You selected: $selectedVehicle for delivery."),
                    ),
                  );
                } else {
                  // Show an error message if no vehicle is selected
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select a vehicle option."),
                    ),
                  );
                }
              },
              child: const Text(
                "Confirm Selection",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
