import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:address_screen/foodscreen.dart'; // Import the correct screen

class Next extends StatefulWidget {
  const Next({
    super.key,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.distance, // Accept distance as a parameter
  });

  final String pickupAddress;
  final String destinationAddress;
  final double distance; // Added distance parameter

  @override
  State<Next> createState() => _NextState();
}

class _NextState extends State<Next> {
  String? selectedParcelType; // Variable to store the selected parcel type

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Set the scaffold background to white
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              left: 0.0,
              right: 0.0,
              top: 30.0,
              bottom: 8.0,
            ),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromARGB(255, 85, 44, 196),
                    Color.fromARGB(255, 172, 87, 228),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    spreadRadius: 10,
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Text(
                    "Parcel Info",
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  "Select parcel type",
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 30),
                _buildParcelOption("Food", 'assets/images/foodimg.svg'),
                const SizedBox(height: 20),
                _buildParcelOption("Documents", 'assets/images/document.svg'),
                const SizedBox(height: 20),
                _buildParcelOption("Electronics", 'assets/images/elec.svg'),
                const SizedBox(height: 30),
                _buildParcelOption("Furniture", 'assets/images/furniture.svg'),
                const SizedBox(height: 20),
                _buildParcelOption("Other", 'assets/images/otheritem.svg'),
                const SizedBox(height: 30),
                Text(
                  "Distance: ${widget.distance.toStringAsFixed(1)} km", // Display the distance
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      
      floatingActionButton: FloatingActionButton.extended(
        onPressed: selectedParcelType != null
            ? () {

              
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Foodscreen(
                      pickupAddress: widget.pickupAddress,
                      destinationAddress: widget.destinationAddress,
                      parcelType: selectedParcelType!,
                      distance: widget.distance, // Pass the distance to Foodscreen
                    ),
                  ),
                );
              }
            : null, // Disable the button if no parcel type is selected
        label: const Text("Next"),
        icon: const Icon(Icons.arrow_forward),
        backgroundColor: selectedParcelType != null
            ? const Color.fromARGB(255, 253, 251, 255)
            : const Color.fromARGB(255, 248, 248, 248), // Disable button color
      ),
    );
  }

  // Reusable method to build parcel type buttons with decoration
  Widget _buildParcelOption(String label, String iconPath) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedParcelType = label; // Set the selected parcel type
        });
      },
      child: AnimatedContainer(
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: selectedParcelType == label
                ? [
                    Colors.deepPurple,
                    Colors.purpleAccent,
                  ] // Highlight selected option
                : [
                    const Color.fromARGB(255, 164, 118, 255),
                    const Color.fromARGB(255, 130, 89, 230),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Parcel Type Icon
            SvgPicture.asset(
              iconPath,
              height: 50,
              width: 50,
            ),
            const SizedBox(width: 20),
            // Parcel Type Label
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
