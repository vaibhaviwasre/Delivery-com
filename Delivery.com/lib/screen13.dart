import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Delivery Partner Information',
      theme: ThemeData(
        primaryColor: const Color(0xFF6A1B9A), 
        scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0), 
        appBarTheme: const AppBarTheme(
          color: Color(0xFF6A1B9A), 
        ),
      ),
      home: const DeliveryBoyInfoScreen(),
    );
  }
}

class DeliveryBoyInfoScreen extends StatelessWidget {
  const DeliveryBoyInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double avatarSize = screenWidth * 0.3;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Delivery Partner Information',
          style: GoogleFonts.poppins(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top Section: Background Gradient with Avatar
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6A1B9A), Color(0xFFAB47BC)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: avatarSize / 2,
                    backgroundColor:
                        const Color.fromARGB(255, 245, 223, 247), 
                    child: SvgPicture.asset('assets/images/deliveryboi.svg',
                    fit: BoxFit.cover,
                    ),
                      
                     
                    ),
                  
                  const SizedBox(height: 10),
                  Text(
                    "John Doe",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, 
                    ),
                  ),
                  Text(
                    "Delivery Partner",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70, 
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Information Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildInfoCard(
                    icon: Icons.phone,
                    label: 'Contact Number',
                    value: '+123 456 7890',
                  ),
                  _buildInfoCard(
                    icon: Icons.email,
                    label: 'Email Address',
                    value: 'johndoe@example.com',
                  ),
                  _buildInfoCard(
                    icon: Icons.location_on,
                    label: 'Address',
                    value: '123 Main St, Springfield',
                  ),
                  _buildInfoCard(
                    icon: Icons.two_wheeler,
                    label: 'Vehicle Type',
                    value: 'Motorbike',
                  ),
                  _buildInfoCard(
                    icon: Icons.badge,
                    label: 'ID Number',
                    value: 'DL123456',
                  ),
                  _buildInfoCard(
                    icon: Icons.calendar_today,
                    label: 'License Expiry Date',
                    value: '12/12/2025',
                  ),
                  _buildInfoCard(
                    icon: Icons.star,
                    label: 'Rating',
                    value: '4.8/5',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE1BEE7), 
          child: Icon(icon, color: const Color(0xFF6A1B9A)), 
        ),
        title: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6A1B9A), 
          ),
        ),
        subtitle: Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4A148C), 
          ),
        ),
      ),
    );
  }
}
