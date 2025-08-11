
import 'package:address_screen/address_screen2.dart';
import 'package:address_screen/chargescreen.dart';
import 'package:address_screen/foodscreen.dart';
import 'package:address_screen/getstarted.dart';
import 'package:address_screen/getstartedscreen.dart';
import 'package:address_screen/screen11.dart';
import 'package:address_screen/screen13.dart';
import 'package:address_screen/signInpage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';


void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(

options: const FirebaseOptions(apiKey: "AIzaSyBIRge-AI61XUgI0wD-llIlSnCt7cSj3No", appId: "1:761054607702:android:c7755711ee450966f6fef7", messagingSenderId: "761054607702", projectId: "deliveryapp-1ae24"), 
);
    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      
      debugShowCheckedModeBanner: false,
      home: GetStarted1stScreen(),
      
    );
  }
}

