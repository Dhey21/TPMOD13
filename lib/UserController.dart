import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  // READ (real-time): mengambil semua data users secara Stream
  // ignore: non_constant_identifier_names
  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: true).snapshots();
  }

  // CREATE: menambahkan data users ke dalam database
  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
