/*
import 'package:flutter/material.dart';
import '../services/location_service.dart';
import '../widgets/common_list_card.dart';

class DisposalMapScreen extends StatefulWidget {
  const DisposalMapScreen({super.key});

  @override
  State<DisposalMapScreen> createState() => _DisposalMapScreenState();
}

class _DisposalMapScreenState extends State<DisposalMapScreen> {
  final LocationService _locationService = LocationService();
  List<Map<String,String>> _places = [];

  @override
  void initState() {
    super.initState();
    _fetchNearby();
  }

  Future<void> _fetchNearby() async {
    final pos = await _locationService.getCurrentLocation();
    final places = await _locationService.getNearbyDisposalPlaces(pos.latitude, pos.longitude);
    setState(() => _places = places);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _places.length,
      itemBuilder: (context, index){
        final p = _places[index];
        return CommonListCard(title: p['name']!, subtitle: p['address']!, icon: Icons.place, onTap: (){});
      },
    );
  }
}*/
