import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OtherItemScreen extends StatefulWidget {
  const OtherItemScreen({super.key});

  @override
  _OtherItemScreenState createState() => _OtherItemScreenState();
}

class _OtherItemScreenState extends State<OtherItemScreen> {
  TextEditingController _itemController = TextEditingController();

  @override
  void dispose() {
    _itemController.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Specify Item", style: GoogleFonts.poppins()),
        backgroundColor: const Color.fromARGB(255, 130, 89, 230),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Please specify the item you want to send.",
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _itemController,
              decoration: InputDecoration(
                labelText: 'Enter Item Name',
                hintText: 'e.g., TV, Sofa, etc.',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_itemController.text.isNotEmpty) {
                  // Proceed with the item
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Item: ${_itemController.text}')),
                  );
                } else {
                  // Show an error if no input is provided
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please specify an item')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 130, 89, 230),
                padding: const EdgeInsets.symmetric(
                    vertical: 12.0, horizontal: 40.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text("Submit", style: GoogleFonts.poppins(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
