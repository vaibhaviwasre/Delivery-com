import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import './screen13.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeliveryInfoScreen(),
    );
  }
}

class DeliveryInfoScreen extends StatefulWidget {
  @override
  _DeliveryInfoScreenState createState() => _DeliveryInfoScreenState();
}

class _DeliveryInfoScreenState extends State<DeliveryInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _altPhoneController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();
  final TextEditingController _couponCodeController = TextEditingController();

  // Firestore collection reference
  final CollectionReference _deliveryInfoCollection =
      FirebaseFirestore.instance.collection('deliveryInfo');

  // Method to save form data to Firestore
  Future<void> _saveToFirebase() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        await _deliveryInfoCollection.add({
          'name': _nameController.text,
          'email': _emailController.text,
          'address': _addressController.text,
          'phone': _phoneController.text,
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order placed successfully!')),
        );
      } catch (e) {
        print('Error saving to Firestore: $e'); 
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to place order')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Delivery Information',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCardTextField(
                controller: _nameController,
                label: 'Recipient Name',
                icon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the recipient name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _emailController,
                label: 'Email Address',
                icon: Icons.email,
                inputType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains('@')) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _addressController,
                label: 'Delivery Address',
                icon: Icons.location_on,
                hintText: 'Enter exact delivery address',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the delivery address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _phoneController,
                label: 'Phone Number',
                icon: Icons.phone,
                inputType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _altPhoneController,
                label: 'Alternate Phone Number',
                icon: Icons.phone_android,
                inputType: TextInputType.phone,
                validator: (value) {
                  return null; 
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _instructionsController,
                label: 'Delivery Instructions',
                icon: Icons.notes,
                maxLines: 3,
                validator: (value) {
                  return null; 
                },
              ),
              const SizedBox(height: 12),
              _buildCardTextField(
                controller: _couponCodeController,
                label: 'Coupon Code',
                icon: Icons.local_offer,
                validator: (value) {
                  return null; 
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  // Check if the form is valid
                  if (_formKey.currentState?.validate() ?? false) {
                    // Save data to Firebase
                    await _saveToFirebase();

                    // Navigate to the DeliveryBoyInfoScreen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeliveryBoyInfoScreen(),
                      ),
                    );
                  } else {
                    // Show a snackbar to inform the user that fields are missing
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please fill all required fields')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:  Text(
                  'Place Order',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
    String? hintText,
    required FormFieldValidator<String> validator,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: TextFormField(
          controller: controller,
          keyboardType: inputType,
          maxLines: maxLines,
          decoration: InputDecoration(
            labelText: label,
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.grey.withOpacity(0.5),
              fontWeight: FontWeight.normal,
            ),
            prefixIcon: Icon(icon, color: const Color.fromARGB(255, 107, 44, 175)),
            border: InputBorder.none,
          ),
          validator: validator,
        ),
      ),
    );
  }
}
