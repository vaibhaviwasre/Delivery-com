import 'package:address_screen/signinpage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GetStarted1stScreen extends StatefulWidget {
  const GetStarted1stScreen({super.key});

  @override
  State<GetStarted1stScreen> createState() => _GetStarted1stScreenState();
}

class _GetStarted1stScreenState extends State<GetStarted1stScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

     SizedBox(

        height: 840,
        width: 400,
        child: SvgPicture.asset('assets/images/backpic.svg',
        fit: BoxFit.cover,
        ),
        
        
       ),
     SafeArea(
       child: Scaffold(
          
          
        
          
        backgroundColor: Colors.transparent,
        
          body: Column(
            
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
                
                
              const SizedBox(
                height: 40,
              ),
              // Heading text
              const Text(
                'Welcome to Our App!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
                
              // Subheading text
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Get started now by exploring our amazing features.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(height: 70),
                
              // "Get Started" button 
             
              SvgPicture.asset('assets/images/letsstart.svg',
              height: 300,
              width: 100,
              ),
                
              const SizedBox(
                height: 130,
              ),
                
               Padding(
                padding:  const EdgeInsets.symmetric(horizontal: 40),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignInScreen()),
                        );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 60), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                
                    ),
                  ),
              
                ),
              ),
                
            ],
          ),
           ),
     ),
      ],
      
    );
  }
}
    
