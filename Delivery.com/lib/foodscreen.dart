import 'package:address_screen/chargescreen.dart';
import 'package:address_screen/moreoption.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Foodscreen extends StatefulWidget {
  final String pickupAddress;
  final String destinationAddress;
  final String parcelType;
  final double distance;

  const Foodscreen({
    super.key,
    required this.pickupAddress,
    required this.destinationAddress,
    required this.parcelType, 
    required this.distance,
  });

  @override
  State<Foodscreen> createState() => _FoodscreenState();
}

class _FoodscreenState extends State<Foodscreen> {
  // Variable to store the selected weight
  String? selectedWeight;

  void navigateToNextScreen(String weight) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Chargescreen(
          pickupAddress: widget.pickupAddress,
          destinationAddress: widget.destinationAddress,
          distance: widget.distance,
          parcelType: widget.parcelType,
          
          parcelWeight: weight, 
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Package details",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.deepPurple,
          centerTitle: true,
        ),
        body: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Select package weight",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20,width: 30,),
            buildWeightOption("1 to 500 gms"),
            buildWeightOption("500 gms to 2 kgs"),
            buildWeightOption("2 kgs to 5 kgs"),
            buildWeightOption("5 kgs to 10 kgs"),
            buildWeightOption("10 kgs to 50 kgs"),
            buildWeightOption("50 kgs to 100 kgs"),
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                bottom: 10,
                left: 50,
                right: 20,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Moreoption(),
                        ),
                      );
                    },
                    child: buildContainer("more"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Padding buildWeightOption(String weight) {
    return Padding(
      padding: const EdgeInsets.only(
         left: 50,
         top: 10,
         right: 20,
         bottom: 10,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              navigateToNextScreen(weight);
            },
            child: buildContainer(weight),
          ),
        ],
      ),
    );
  }

  // Helper method to build the common container for options
  Container buildContainer(String text) {
    return Container(
      height: 60,
      width: 300,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 109, 65, 255),
            Color.fromARGB(255, 155, 69, 195),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 5,
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
