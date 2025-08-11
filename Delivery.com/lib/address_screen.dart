import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  TextEditingController locationController = TextEditingController();

  void openBottomSheet() {
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return Material(
            child: Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).viewInsets.left,
                top: 20,
                right: 20,
                bottom: 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text('Settings'),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  Container(
                    height: 200,
                    width: 300,
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  openBottomSheet();
                },
                icon: const Icon(Icons.menu_outlined),
              ),
              const SizedBox(
                width: 250,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "NEW DELIVERY",
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Column(children: [
            Center(
              child: Align(
                alignment: Alignment.center,
                child: SmoothPageIndicator(
                  controller: PageController(),
                  count: 4,
                  effect: const JumpingDotEffect(
                    dotHeight: 16,
                    dotWidth: 16,
                    jumpScale: .7,
                    verticalOffset: 15,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              "Select pickup address",
              style: GoogleFonts.poppins(
                  fontSize: 20, fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(
              height: 40,
            ),
            const TextField(
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.search),
                hintText: "Enter address",
                hintStyle: TextStyle(
                  color: Colors.grey,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(20),
                  ),
                ),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}
