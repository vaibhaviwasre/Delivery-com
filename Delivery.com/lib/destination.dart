import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import './firestoreservices.dart';
import './confirmationscreen.dart';

class DeliveryAddressScreen extends StatefulWidget {
  final String pickupAddress;

  const DeliveryAddressScreen({Key? key, required this.pickupAddress})
      : super(key: key);

  @override
  State<DeliveryAddressScreen> createState() => _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState extends State<DeliveryAddressScreen> {
  List<String> puneAddresses = [
    "Shivajinagar, Pune",
    "Koregaon Park, Pune",
    "Hinjawadi, Pune",
    "Kothrud, Pune",
    "Viman Nagar, Pune",
    "Aundh, Pune",
    "Baner, Pune",
    "Pimpri-Chinchwad, Pune",
    "Magarpatta, Pune",
    "Hadapsar, Pune",
  ];

  List<String> filteredAddresses = [];
  TextEditingController searchController = TextEditingController();
  String? _selectedDestinationAddress;

  @override
  void initState() {
    super.initState();
    filteredAddresses = List.from(puneAddresses);
    searchController.addListener(_filterAddresses);
  }

  void _filterAddresses() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredAddresses = puneAddresses
          .where((address) => address.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_filterAddresses);
    searchController.dispose();
    super.dispose();
  }

  double calculateDistance(String pickup, String destination) {
    Map<String, Map<String, double>> distanceMatrix = {
      "Shivajinagar, Pune": {"Koregaon Park, Pune": 5.0, "Hinjawadi, Pune": 15.0},
      "Koregaon Park, Pune": {"Shivajinagar, Pune": 5.0, "Hinjawadi, Pune": 17.0},
    };
    return distanceMatrix[pickup]?[destination] ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    double distance = _selectedDestinationAddress != null
        ? calculateDistance(widget.pickupAddress, _selectedDestinationAddress!)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Destination",
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              "Pickup Address: ${widget.pickupAddress}",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                suffixIcon: Icon(Icons.search),
                hintText: "Search Destination",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredAddresses.length,
              itemBuilder: (context, index) {
                final address = filteredAddresses[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      address,
                      style: GoogleFonts.poppins(fontSize: 16),
                    ),
                    onTap: () {
                      setState(() {
                        _selectedDestinationAddress = address;
                        searchController.text = address;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          if (_selectedDestinationAddress != null) ...[
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Distance: ${distance.toStringAsFixed(1)} km",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepPurple,
                ),
              ),
            ),
          ],
          GestureDetector(
            onTap: () async {
              if (_selectedDestinationAddress != null) {
                await FirestoreService().saveDeliveryDetails(
                  pickupAddress: widget.pickupAddress,
                  destinationAddress: _selectedDestinationAddress!,
                  distance: distance,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ConfirmationScreen(
                      pickupAddress: widget.pickupAddress,
                      destinationAddress: _selectedDestinationAddress!,
                      distance: distance,
                    ),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please select a destination address"),
                  ),
                );
              }
            },
            child: Container(
              height: 50,
              width: 300,
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: const Center(
                child: Text(
                  "Confirm Destination",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color:Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
