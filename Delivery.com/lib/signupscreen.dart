import 'package:address_screen/address_screen2.dart';
import 'package:address_screen/signinpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _ispassvisible = false;

  Future<void> _registerUser() async {
    try {
      // Create a new user with Firebase Authentication
      final UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // Get the created user
      final User? user = userCredential.user;

      // Optionally store additional user information
      if (user != null) {
        await user.updateDisplayName(_nameController.text.trim());
        // Add user data to Firestore 
      }

      // Navigate to the next screen
      Navigator.pop(
        context,
        MaterialPageRoute(builder: (context) => const SignInScreen()),
      );

      // Show a success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registration successful! Welcome, ${user?.email}")),
      );
    } on FirebaseAuthException catch (e) {
      // Show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.message}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(
          'assets/images/backpic.svg',
          fit: BoxFit.cover,
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              const SizedBox(height: 50),
              Text(
                'Create a new account',
                style: GoogleFonts.poppins(
                    fontSize: 28, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              Center(
                child: Container(
                  height: 600,
                  width: 350,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(247, 247, 247, 1),
                    borderRadius: BorderRadius.all(
                      Radius.circular(15),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 6,
                        blurStyle: BlurStyle.outer,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 30),
                        Text(
                          "Enter your name",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                        TextField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            hintText: 'Enter name',
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Enter email",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                        TextField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            hintText: 'Enter email',
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Enter contact number",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                        TextField(
                          controller: _contactController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            hintText: 'Enter 10-digit contact number',
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Enter password",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                        TextField(
                          controller: _passwordController,
                          obscureText: !_ispassvisible,
                          decoration: InputDecoration(
                            
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            hintText: 'Enter password',
                
                              suffixIcon: IconButton(
                                    icon: Icon(_ispassvisible? Icons.visibility: Icons.visibility_off,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _ispassvisible =
                                            !_ispassvisible; // Toggle visibility
                                      });
                                    },
                                  ),
                            
                          ),
                          
                        ),
                        const SizedBox(height: 100),
                        ElevatedButton(
                          onPressed: _registerUser,

                          
                          child: Text(
                            "Register",
                            style: GoogleFonts.poppins(
                                fontSize: 28, fontWeight: FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ],
    );
  }
}
