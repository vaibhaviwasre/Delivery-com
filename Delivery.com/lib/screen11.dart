import 'package:address_screen/screen12.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Screen11 extends StatefulWidget {
  const Screen11({super.key});

  @override
  State<Screen11> createState() => _Screen11State();
}

class _Screen11State extends State<Screen11> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payment Options',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        textTheme: GoogleFonts.poppinsTextTheme(), 
      ),
      debugShowCheckedModeBanner: false,
      home: const PaymentOptionsScreen(),
    );
  }
}

class PaymentOptionsScreen extends StatefulWidget {
  const PaymentOptionsScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PaymentOptionsScreenState createState() => _PaymentOptionsScreenState();
}

class _PaymentOptionsScreenState extends State<PaymentOptionsScreen> {
  String _selectedPaymentMethod = 'Credit Card';

  void _onPaymentMethodSelected(String method) {
    setState(() {
      _selectedPaymentMethod = method;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Payment Options",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 4,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                'Choose Payment Method',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView(
                children: [
                  PaymentOption(
                    title: 'Credit Card',
                    icon: Icons.credit_card,
                    isSelected: _selectedPaymentMethod == 'Credit Card',
                    onTap: () => _onPaymentMethodSelected('Credit Card'),
                  ),
                  PaymentOption(
                    title: 'PayPal',
                    icon: Icons.payment,
                    isSelected: _selectedPaymentMethod == 'PayPal',
                    onTap: () => _onPaymentMethodSelected('PayPal'),
                  ),
                  PaymentOption(
                    title: 'Google Pay',
                    icon: Icons.account_balance_wallet,
                    isSelected: _selectedPaymentMethod == 'Google Pay',
                    onTap: () => _onPaymentMethodSelected('Google Pay'),
                  ),
                  PaymentOption(
                    title: 'PhonePe',
                    icon: Icons.phone_android,
                    isSelected: _selectedPaymentMethod == 'PhonePe',
                    onTap: () => _onPaymentMethodSelected('PhonePe'),
                  ),
                  PaymentOption(
                    title: 'Cash on Delivery',
                    icon: Icons.money,
                    isSelected: _selectedPaymentMethod == 'Cash on Delivery',
                    onTap: () => _onPaymentMethodSelected('Cash on Delivery'),
                  ),
                  PaymentOption(
                    title: 'Paytm',
                    icon: Icons.local_atm,
                    isSelected: _selectedPaymentMethod == 'Paytm',
                    onTap: () => _onPaymentMethodSelected('Paytm'),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Confirm payment and navigate
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Payment Confirmed'),
                    content: Text('You selected $_selectedPaymentMethod.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  DeliveryInfoScreen(),
                            ),
                          );
                        },
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Proceed to Payment',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentOption extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentOption({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [const Color.fromARGB(255, 83, 50, 140), const Color.fromARGB(255, 152, 77, 202)],
                )
              : null,
          color: isSelected ? null : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? Colors.white : Colors.deepPurple,
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

