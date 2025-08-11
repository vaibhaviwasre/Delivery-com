import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveDeliveryDetails({
    required String pickupAddress,
    required String destinationAddress,
    required double distance,
  }) async {
    try {
      await _firestore.collection('deliveries').add({
        'pickupAddress': pickupAddress,
        'destinationAddress': destinationAddress,
        'distance': distance,
        'timestamp': FieldValue.serverTimestamp(),
      });
      print("Delivery details saved successfully!");
    } catch (e) {
      print("Error saving delivery details: $e");
    }
  }
}
