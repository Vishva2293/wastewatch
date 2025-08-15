/*
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> logWaste(String userId, Map<String, dynamic> data) async {
    await _db.collection('users').doc(userId).collection('waste_logs').add(data);
  }

  Stream<QuerySnapshot> getWasteLogs(String userId) {
    return _db.collection('users').doc(userId).collection('waste_logs').snapshots();
  }

  Future<void> setUserGoals(String userId, Map<String, dynamic> goals) async {
    await _db.collection('users').doc(userId).set({'goals': goals}, SetOptions(merge: true));
  }

  Stream<DocumentSnapshot> getUserGoals(String userId) {
    return _db.collection('users').doc(userId).snapshots();
  }
}*/
