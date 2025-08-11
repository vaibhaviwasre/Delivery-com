import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import './screen5.dart'; 

class ConfirmationScreen extends StatelessWidget {
  final String pickupAddress;
  final String destinationAddress;
  final double distance; 

  const ConfirmationScreen({
    super.key,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.distance, 
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Confirm Details",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Pickup Address:",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              pickupAddress,
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const Divider(height: 30),
            Text(
              "Destination Address:",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              destinationAddress,
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const Divider(height: 30),
            Text(
              "Distance:",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "${distance.toStringAsFixed(1)} km", // Display the distance
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to the NextPage with both pickup and destination addresses
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Next(
                        pickupAddress: pickupAddress,
                        destinationAddress: destinationAddress,
                        distance: distance, // Pass the distance to the next screen
                      ),
                    ),
                  );
                  // Show Snackbar confirmation
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Details Confirmed!")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  backgroundColor: const Color.fromARGB(255, 97, 39, 155),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Confirm",
                  style: TextStyle(fontSize: 18
                  ,color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
