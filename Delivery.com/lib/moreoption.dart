import 'package:address_screen/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Moreoption extends StatefulWidget {
  const Moreoption({super.key});

  @override
  State<Moreoption> createState() => _MoreoptionState();
}

class _MoreoptionState extends State<Moreoption> {

  TextEditingController weightController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        
           
          backgroundColor: Colors.white,
        
            
            
         //  Center(
           //   child: SvgPicture.asset(
             //   'assets/images/flower.svg',
               // fit: BoxFit.contain,
               // width: 200, // Specify width of the overlay image
                //height: 200,
        
              //),
              body: Column(
                children: [
        
                  const SizedBox(
                    height: 50,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(

                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 99, 44, 229),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 5,
                            blurStyle: BlurStyle.normal,
                          ),
                        ]
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(13),
                        child: Center(
                          child: Text("Specify the correct weight and description of your parcel",
                              style: GoogleFonts.poppins(fontSize: 18,fontWeight: FontWeight.w500,color:Colors.white,),
                          ),
                        ),
                      ),
                    ),
                  ),
        
                 const SizedBox(
                    height: 20,
                  ),
        
                  Text("Enter desired weight",
                     style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w400,),
                  ),
        
                   Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: TextField(
                      controller: weightController,
                      decoration: const InputDecoration(
                        hintText: 'enter weight of your parcel',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                        ),
                      border:OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      ),
                                       
                                       ),
                   ),
                          
                            const SizedBox(
                    height: 20,
                  ),
        
                  Text("Enter description",
                     style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w400,),
                  ),
        
                   Container(
        
                    height: 300,
                     child: Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: TextField(
                        controller: descriptionController,
                        decoration: const InputDecoration(
                          hintText: 'enter description of your parcel',
                          hintStyle: TextStyle(
                            
                            color: Colors.grey,
                          ),
                        border:OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(20),
                          ),
                        ),
                               
                        ),
                        maxLines: 5,
                                       
                                       ),
                     ),
                   ),
                   GestureDetector(
                    onTap: () {
                     Navigator.push(
                                         context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                               VehicleOptionSelector(),
                                          ),
                      );
                    },
                     child: Container(
                      height: 60,
                      width: 300,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 99, 44, 229),
                         borderRadius: BorderRadius.circular(
                          20,
                         ),
                         boxShadow: const [
                          BoxShadow(
                            color: Colors.black,
                            blurRadius: 5,
                            blurStyle: BlurStyle.normal,
                          ),
                     
                         ]
                      ),
                      child: Center(
                        child: Text('Proceed for vehicle',
                        style: GoogleFonts.poppins(fontSize: 20,fontWeight: FontWeight.w300,color: Colors.white),),
                      ),
                     ),
                   ),
                   
                ],
              ),
            
        );
    
  }
}