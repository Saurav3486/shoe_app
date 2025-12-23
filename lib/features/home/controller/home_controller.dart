import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class HomeController {
  Future<String?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Check Service
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      debugPrint('Location services are disabled.');
      return "GPS Disabled";
    }

    // 2. Check/Request Permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        debugPrint('Location permissions are denied');
        return "Permission Denied";
      }
    }

    if (permission == LocationPermission.deniedForever) {
      debugPrint('Location permissions are permanently denied.');
      return "Permission Blocked";
    }

    // 3. Get Position
    Position? position;
    try {
      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      debugPrint("Got Position: ${position.latitude}, ${position.longitude}");
    } catch (e) {
      debugPrint("Error getting GPS position: $e");
      return "Locating Error";
    }

    // 4. Try Native Geocoding
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String city = place.locality ?? place.subLocality ?? "";
        String state = place.administrativeArea ?? "";

        if (city.isNotEmpty) {
          return "$city${state.isNotEmpty ? ', $state' : ''}";
        }
      }
    } catch (e) {
      debugPrint("Native Geocoding failed: $e. Using fallback...");
    }

    // 5. Fallback: OpenStreetMap API
    try {
      debugPrint("Trying OpenStreetMap fallback...");
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=${position.latitude}&lon=${position.longitude}&zoom=10',
      );
      // Add proper User-Agent to avoid blocking
      final response = await http.get(
        url,
        headers: {'User-Agent': 'FlutterShoeTestApp/1.0 (test@example.com)'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final address = data['address'];
        if (address != null) {
          String city =
              address['city'] ??
              address['town'] ??
              address['village'] ??
              address['county'] ??
              "";
          String state = address['state'] ?? "";
          if (city.isNotEmpty) {
            return "$city${state.isNotEmpty ? ', $state' : ''}";
          }
        }
      } else {
        debugPrint("OSM API failed: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("API Fallback failed: $e");
    }

    // 6. Last Resort: Return Coordinates
    return "${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}";
  }
}
