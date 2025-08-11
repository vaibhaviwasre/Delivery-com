import 'package:address_screen/destination.dart';
import 'package:address_screen/history.dart';
import 'package:address_screen/signinpage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddressScreen2 extends StatefulWidget {
  const AddressScreen2({super.key});

  @override
  State<AddressScreen2> createState() => _AddressScreen2State();
}

class _AddressScreen2State extends State<AddressScreen2> {
  // Hardcoded list of pickup locations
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
  String? _selectedAddress;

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

  void _onAddressSelected(String address) {
    setState(() {
      _selectedAddress = address;
      searchController.text = address; // Update TextField with the selected address
    });
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const SignInScreen()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    searchController.removeListener(_filterAddresses);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "NEW DELIVERY",
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Text(
                'Menu',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_circle),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("History"),
              onTap: () {
                
              Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HistoryScreen()),
    );
              },
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip),
              title: const Text("Privacy Policy"),
              onTap: () {
                // Navigate to Privacy Policy screen
                Navigator.pop(context);
                _showPrivacyPolicy(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About"),
              onTap: () {
                // Navigate to About screen
                Navigator.pop(context);
                _showAbout(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "Select pickup address",
            style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                suffixIcon: Icon(Icons.search),
                hintText: "Search or Enter address",
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: filteredAddresses.length,
              itemBuilder: (context, index) {
                final address = filteredAddresses[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: ListTile(
                    title: Text(
                      address,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(
                      Icons.location_on,
                      color: _selectedAddress == address ? Colors.green : Colors.deepPurple,
                    ),
                    onTap: () => _onAddressSelected(address),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {
              if (_selectedAddress != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DeliveryAddressScreen(pickupAddress: _selectedAddress!),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please select a pickup address"),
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
                  "Confirm Address",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color:Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Privacy Policy"),
        content: const Text("Your privacy is important to us. We do not share your data."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("About"),
        content: const Text(
          "This is a delivery app designed to provide efficient services in Pune. Version 1.0",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }
}
