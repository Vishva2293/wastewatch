import 'package:flutter/material.dart';
import '../Utils/firestore_service.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';
import '../custom/stat_card.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
   // final FirestoreService firestore = FirestoreService();

    return Text ("Insights Screen is under construction");

    /*  StreamBuilder<QuerySnapshot>(
      stream: firestore.getWasteLogs('user123'),
      builder: (context, snapshot) {
        if(!snapshot.hasData){
          return const Center(child: CircularProgressIndicator());
        }
        final docs = snapshot.data!.docs;
        int recyclable = docs.where((d) => d['category'] == 'Recyclable').length;
        int organic = docs.where((d) => d['category'] == 'Organic').length;
        int eWaste = docs.where((d) => d['category'] == 'E-Waste').length;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              StatCard(title: 'Recyclable', count: recyclable, color: Colors.green),
              StatCard(title: 'Organic', count: organic, color: Colors.orange),
              StatCard(title: 'E-Waste', count: eWaste, color: Colors.red),
            ],
          ),
        );
      },
    );*/
  }
}