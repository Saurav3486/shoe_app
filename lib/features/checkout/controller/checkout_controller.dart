import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart';

class CheckoutController extends GetxController {
  // Form values
  final email = "rumenhussen@gmail.com".obs;
  final phone = "+88-692 -764-269".obs;
  final address = "Newahall St 36, London, 12908 - UK".obs;

  // Map settings
  final mapController = MapController();
  final initialPosition = const LatLng(51.5074, -0.1278); // London
  final Rx<LatLng> selectedPosition = const LatLng(51.5074, -0.1278).obs;

  Future<void> onLocationPicked(LatLng position) async {
    selectedPosition.value = position;
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        address.value =
            "${place.street}, ${place.locality}, ${place.postalCode} - ${place.country}";
      }
    } catch (e) {
      Get.snackbar("Error", "Could not fetch address Details");
    }
  }

  Future<void> searchAddress(String query) async {
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        Location loc = locations.first;
        final newPos = LatLng(loc.latitude, loc.longitude);
        selectedPosition.value = newPos;
        mapController.move(newPos, 15);
        address.value = query; // Or fetch formatted address
      }
    } catch (e) {
      Get.snackbar("Error", "Address not found");
    }
  }

  // Payment
  final selectedPaymentMethod = "Paypal Card".obs;
  final paymentMethods = ["Paypal Card", "Credit Card", "Apple Pay"].obs;

  void updatePaymentMethod(String? newValue) {
    if (newValue != null) {
      selectedPaymentMethod.value = newValue;
    }
  }

  // Simulation of passed arguments or cart totals
  final subtotal = 0.0.obs;
  final shipping = 0.0.obs;
  double get total => subtotal.value + shipping.value;

  @override
  void onInit() {
    super.onInit();
    loadArguments();
  }

  @override
  void onReady() {
    super.onReady();
    loadArguments();
  }

  void loadArguments() {
    // Retrieve arguments passed from Cart/Home
    if (Get.arguments != null && Get.arguments is Map) {
      final args = Get.arguments as Map;
      if (args.containsKey('subtotal')) {
        subtotal.value = (args['subtotal'] as num).toDouble();
      }
      if (args.containsKey('shipping')) {
        shipping.value = (args['shipping'] as num).toDouble();
      }
    }
  }

  void processPayment() {
    // Show loading or just wait
    Future.delayed(const Duration(milliseconds: 1500), () {
      final theme = Get.theme;
      final isDark = theme.brightness == Brightness.dark;

      Get.dialog(
        Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            // Removed fixed height to allow auto-adjust
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Auto size
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 134,
                  height: 134,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.blue.shade900.withOpacity(0.3)
                        : Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      "assets/images/celebration.png",
                      width: 86,
                      height: 86,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Your Payment Is\nSuccessful",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity, // Responsive width
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.offAllNamed('/'); // NameRoutes.home
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF4CA0E0,
                      ), // Adjust to match image blue
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    child: const Text(
                      "Back To Shopping",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        barrierDismissible: false,
      );
    });
  }
}
