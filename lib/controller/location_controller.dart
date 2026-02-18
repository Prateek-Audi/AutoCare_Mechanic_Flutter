import 'package:get/get.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class LocationController extends GetxController{
  Position? _currentPosition;
  var addressController=TextEditingController().obs;
  var isLoading=false.obs;
  Position? get currentPosition => _currentPosition;
  LatLng initialLocation = LatLng(0, 0);

  @override
  void onInit() {
    super.onInit();
    initializeLocation();
  }
  // Method to get the current location
  Future<LatLng?> getCurrentLocation() async {
    isLoading.value=true;
    try {
      // Check for location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission != LocationPermission.whileInUse && permission != LocationPermission.always) {
          return null; // Permission denied
        }
      }

      // Get the current position
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      getAddressFromLatLng(position.latitude, position.longitude);
      return LatLng(position.latitude, position.longitude);
    } catch (e) {
      print("Error getting location: $e");
      isLoading.value=false;
      return null; // Return null if there's an error
    }
  }

  Future<void> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      List<Placemark> placeMarks = await placemarkFromCoordinates(latitude, longitude);
      if (placeMarks.isNotEmpty) {
        Placemark place = placeMarks.first;
        debugPrint('Address: ${place.name}, ${place.administrativeArea},${place.subLocality},${place.subAdministrativeArea}, ${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}');
        addressController.value.text='${place.name},${place.subLocality},${place.locality}, ${place.postalCode}, ${place.country}';
        isLoading.value=false;
        initialLocation=LatLng(latitude, longitude);
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> initializeLocation() async {
    LatLng? currentLocation = await getCurrentLocation();
    if (currentLocation != null) {
      print("Current Location: ${currentLocation.latitude}, ${currentLocation.longitude}");
      initialLocation=LatLng(currentLocation.latitude, currentLocation.longitude);
    } else {
      print("Using Initial Location: ${initialLocation.latitude}, ${initialLocation.longitude}");
    }
  }
}