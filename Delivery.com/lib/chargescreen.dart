import 'package:address_screen/screen11.dart';
import 'package:address_screen/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Chargescreen extends StatelessWidget {
  final String pickupAddress;
  final String destinationAddress;
  final String parcelType;
  final String parcelWeight;
  final double distance;

  const Chargescreen({
    super.key,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.parcelType,
    required this.parcelWeight,
    required this.distance, 
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        
        title: Text(
          "Charges",
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
           const SizedBox(
            height: 30,
           ),
            Container(
              height: 50,
              width: 400,
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.all(
                  Radius.circular(15),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 5,
                    
                  )
                ]
              ),
              child: Center(
                    
                child: Text(
                
                  "Pickup Address: $pickupAddress",
                  
                  style: GoogleFonts.poppins(fontSize: 18,color: Colors.white,),
                  
                ),
              ),
            ),
        
            const SizedBox(
              height: 20,
            ),
            Container(
                height: 50,
              width: 400,
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.all(
                  Radius.circular(15),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 5,
                    
                  )
                ]
              ),
              child: Center(
                child: Text(
                  "Destination Address: $destinationAddress",
                  style: GoogleFonts.poppins(fontSize: 16,color: Colors.white,),
                ),
              ),
            ),
            const SizedBox(
              height: 100,
            ),
            
        
               Text(
                "Parcel Type: $parcelType",
                style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w500,),
              ),
        
              const SizedBox(height: 10),
            
            Text(
              "Parcel Weight: $parcelWeight",
              style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),
            Text(
              "Distance: ${distance.toStringAsFixed(2)} km", // Display the distance
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 70),
            // You can use this distance to calculate the charges here
            Container(
              height: 50,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(
                  15,
        
                ),
        
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 10,
                  )
                ]
              ),
        
              child: Center(
                child: Text(
                  "Estimated Charges: ${calculateCharges(distance)}",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.white,),
                ),
              ),
            ),
        
            const SizedBox(
              height: 150,
            ),
        
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> VehicleOptionSelector()),);
              },
              child: Container(
        
                height: 50,
                width: 200,
                decoration: const BoxDecoration(
        
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                  color: Colors.deepPurple,
        
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      blurRadius: 10,
                    )
                  ]
                  
                ),
                child: Center(
                  child: Text('Proceed',
                  
                  style: GoogleFonts.poppins(fontSize: 22,color: Colors.white,fontWeight: FontWeight.w700),),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Method to calculate charges based on distance (you can modify this logic)
  String calculateCharges(double distance) {
    double baseCharge = 50; // Base charge
    double distanceCharge = distance * 30; // Example charge per km

    double totalCharge = baseCharge + distanceCharge;

    return "Rs.${totalCharge.toStringAsFixed(2)}";
  }
}
