import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressController extends GetxController {
  final isLocating = false.obs;
  final selectedAddressIndex = 0.obs;

  final currentMapLatLng = const LatLng(28.6139, 77.2090).obs;
  final mapMarkerAddress = ''.obs;
  GoogleMapController? googleMapController;

  final addresses = <Map<String, String>>[
    {
      'type': 'Home',
      'isDefault': 'true',
      'line1': '221B Baker Street',
      'line2': 'London, UK',
      'phone': '+44 1234567890'
    },
    {
      'type': 'Office',
      'isDefault': 'false',
      'line1': '100 Queen Street',
      'line2': 'London, UK',
      'phone': '+44 9876543210'
    },
    {
      'type': 'Mom\'s House',
      'isDefault': 'false',
      'line1': 'Flat 2, 10 Downing Street',
      'line2': 'London, UK',
      'phone': '+44 1122334455'
    }
  ].obs;

  Future<void> openLiveMapScreen() async {
    try {
      isLocating.value = true;
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          isLocating.value = false;
          Get.snackbar('Permission Denied', 'Location permission is required.');
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        isLocating.value = false;
        Get.snackbar('Permission Blocked', 'Enable permissions from device settings.');
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      currentMapLatLng.value = LatLng(position.latitude, position.longitude);
      isLocating.value = false;

      await updateAddressFromCoordinates(currentMapLatLng.value);
      Get.to(() => const MapSelectionScreen());
    } catch (e) {
      isLocating.value = false;
      Get.snackbar('Error', 'Could not open map screen.');
    }
  }

  Future<void> updateAddressFromCoordinates(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String street = place.street ?? '';
        String locality = place.locality ?? '';
        String country = place.country ?? '';
        mapMarkerAddress.value = '$street, $locality, $country';
      }
    } catch (_) {}
  }

  void onMapCameraMove(CameraPosition cameraPosition) {
    currentMapLatLng.value = cameraPosition.target;
  }

  void onMapCameraIdle() {
    updateAddressFromCoordinates(currentMapLatLng.value);
  }

  void saveConfirmedLocation() {
    if (mapMarkerAddress.value.isNotEmpty) {
      addresses.add({
        'type': 'Current Location',
        'isDefault': 'false',
        'line1': mapMarkerAddress.value,
        'line2': '',
        'phone': '+91 98765 43210'
      });
      selectedAddressIndex.value = addresses.length - 1;
      Get.back();
    }
  }

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }
}

class MapSelectionScreen extends GetView<AddressController> {
  const MapSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text('Move map to pick location', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
      body: Stack(
        children: [
          Obx(() => GoogleMap(
            initialCameraPosition: CameraPosition(target: controller.currentMapLatLng.value, zoom: 16),
            onMapCreated: (mapController) => controller.googleMapController = mapController,
            onCameraMove: controller.onMapCameraMove,
            onCameraIdle: controller.onMapCameraIdle,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
          )),
          const Center(
            child: Padding(
              padding: EdgeInsets.only(bottom: 36),
              child: Icon(Icons.location_on, color: Color(0xFFD32F2F), size: 40),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Color(0xFF008000), size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Obx(() => Text(
                          controller.mapMarkerAddress.value.isEmpty ? 'Loading location details...' : controller.mapMarkerAddress.value,
                          style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                        )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => controller.saveConfirmedLocation(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF008000),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('Confirm Location', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
