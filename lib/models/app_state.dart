import 'package:flutter/material.dart';
import 'property.dart';

class Booking {
  final Property property;
  final String date;
  final String duration;
  final bool isConfirmed;

  Booking({
    required this.property,
    required this.date,
    required this.duration,
    this.isConfirmed = true,
  });
}

class AppState extends ChangeNotifier {
  // Singleton instance
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal() {
    // Populate one initial past booking for demonstration
    _bookings.add(
      Booking(
        property: mockProperties[3], // The Urban Nest PG
        date: "01 Jan 2026",
        duration: "6 Months",
        isConfirmed: false, // Will show under "Past" or completed
      ),
    );
  }

  final List<Booking> _bookings = [];
  List<Booking> get bookings => List.unmodifiable(_bookings);

  void addBooking(Property property, String date, String duration) {
    _bookings.add(
      Booking(
        property: property,
        date: date,
        duration: duration,
        isConfirmed: true,
      ),
    );
    notifyListeners();
  }

  // Active Filters state
  String selectedPropertyType = "All";
  RangeValues priceRange = const RangeValues(8000, 25000);
  String selectedOccupancy = "All";
  String selectedGenderPreference = "All";
  List<String> selectedAmenities = [];

  void resetFilters() {
    selectedPropertyType = "All";
    priceRange = const RangeValues(8000, 25000);
    selectedOccupancy = "All";
    selectedGenderPreference = "All";
    selectedAmenities.clear();
    notifyListeners();
  }

  void updateFilters({
    required String type,
    required RangeValues price,
    required String occupancy,
    required String gender,
    required List<String> amenities,
  }) {
    selectedPropertyType = type;
    priceRange = price;
    selectedOccupancy = occupancy;
    selectedGenderPreference = gender;
    selectedAmenities = amenities;
    notifyListeners();
  }
}
