import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class TrackOrderController extends GetxController {

  final currentLocation = const LatLng(26.8467, 80.9462).obs;

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {

    bool serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return;

    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission =
      await Geolocator.requestPermission();
    }

    Position position =
    await Geolocator.getCurrentPosition();

    currentLocation.value = LatLng(
      position.latitude,
      position.longitude,
    );
  }
}