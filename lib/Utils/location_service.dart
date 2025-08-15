/*
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }

  // For demonstration, return dummy nearby disposal locations
  Future<List<Map<String, String>>> getNearbyDisposalPlaces(double lat, double lng) async {
    return [
      {'name': 'E-Waste Center', 'address': '123 Main St'},
      {'name': 'Compost Hub', 'address': '456 Green Ave'},
      {'name': 'Second-Hand Store', 'address': '789 Recycle Rd'},
    ];
  }
}*/
