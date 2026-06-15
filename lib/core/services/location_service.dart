import 'dart:async';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  Position? _cachedPosition;
  Placemark? _cachedPlacemark;
  DateTime? _cacheTime;

  static const Duration _cacheDuration = Duration(minutes: 5);

  Future<bool> requestLocationPermission() async {
    try {
      PermissionStatus status = await Permission.location.status;

      if (status.isDenied) {
        status = await Permission.location.request();
      }

      if (status.isPermanentlyDenied) {
        return false;
      }

      return status.isGranted;
    } catch (_) {
      return false;
    }
  }

  Future<bool> requestNotificationPermission() async {
    try {
      PermissionStatus status = await Permission.notification.status;

      if (status.isDenied) {
        status = await Permission.notification.request();
      }

      return status.isGranted;
    } catch (_) {
      return false;
    }
  }

  Future<Position> getCurrentLocation() async {
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationServiceDisabledException();
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permission denied. Please allow location access to proceed.");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions are permanently denied. Please enable them in system settings.");
    }

    try {
      final Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );
      return position;
    } catch (_) {
      final Position? lastKnown = await Geolocator.getLastKnownPosition();

      if (lastKnown != null) {
        return lastKnown;
      }

      throw Exception("Failed to retrieve GPS location coordinates.");
    }
  }

  Future<Placemark> _getPlacemark() async {
    final now = DateTime.now();
    if (_cachedPlacemark != null &&
        _cachedPosition != null &&
        _cacheTime != null &&
        now.difference(_cacheTime!) < _cacheDuration) {
      return _cachedPlacemark!;
    }

    final Position position = await getCurrentLocation();

    try {
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      ).timeout(const Duration(seconds: 8));

      if (placemarks.isEmpty) {
        throw Exception("No address results found for coordinates.");
      }

      _cachedPosition = position;
      _cachedPlacemark = placemarks.first;
      _cacheTime = now;
      return _cachedPlacemark!;
    } catch (e) {
      if (_cachedPlacemark != null) {
        return _cachedPlacemark!;
      }
      throw Exception("Failed to detect city/address details from coordinates. Please check your network.");
    }
  }

  Future<String> getCurrentCity() async {
    final Placemark placemark = await _getPlacemark();
    final String city = placemark.locality ?? placemark.subAdministrativeArea ?? placemark.name ?? "";
    if (city.isEmpty) {
      throw Exception("Could not determine city name from location details.");
    }
    return city;
  }

  Future<String> getCurrentState() async {
    final Placemark placemark = await _getPlacemark();
    final String state = placemark.administrativeArea ?? "";
    if (state.isEmpty) {
      throw Exception("Could not determine state name from location details.");
    }
    return state;
  }

  Future<String> getCurrentCountry() async {
    final Placemark placemark = await _getPlacemark();
    final String country = placemark.country ?? "";
    if (country.isEmpty) {
      throw Exception("Could not determine country name from location details.");
    }
    return country;
  }
}
