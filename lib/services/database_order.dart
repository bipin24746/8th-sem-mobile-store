import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseOrder {
  final CollectionReference ordersCollection =
  FirebaseFirestore.instance.collection('Orders');

  Future<void> placeOrder(
      String userId,
      String userName,
      String userAddress,
      String userMobile,
      String userEmail,
      List<Map<String, dynamic>> products,
      ) async {
    if (userId.isEmpty) {
      print("Error: User is not logged in.");
      return;
    }

    try {
      // Save order
      await ordersCollection.add({
        'userId': userId,
        'userName': userName,
        'userAddress': userAddress,
        'userMobile': userMobile,
        'userEmail': userEmail,
        'products': products,
        'orderDate': FieldValue.serverTimestamp(),
        'status': 'Pending',
      });

      // 🔥 Increment order count for each product
      for (var product in products) {
        final productId = product['productId'];
        if (productId != null && productId.isNotEmpty) {
          await FirebaseFirestore.instance
              .collection('Evault Products')
              .doc(productId)
              .update({
            'orders': FieldValue.increment(1),
          });
        }
      }

      print("Order placed successfully.");
    } catch (e) {
      print("Failed to place order: $e");
    }
  }
}
