// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../models/order.dart' as app; // ✅ Use prefix to avoid name conflict

// class FirebaseDataSource {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   /// ✅ Save order to Firestore
//   Future<void> saveOrder(app.Order order) async {
//     await _firestore.collection('orders').add(order.toMap());
//   }

//   /// ✅ Listen to all order updates in real-time
//   Stream<List<app.Order>> getOrders() {
//     return _firestore.collection('orders').snapshots().map(
//       (snapshot) => snapshot.docs.map(
//         (doc) => app.Order.fromMap(doc.data() as Map<String, dynamic>)
//       ).toList(),
//     );
//   }
// }
