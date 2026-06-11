import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../services/api_service.dart';
import 'property.dart';
import 'user_profile.dart';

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
  
  UserProfile? _currentUser;
  UserProfile? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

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

    // Bind session expiration callback to clear state and notify UI
    ApiService().onSessionExpired = () {
      _currentUser = null;
      notifyListeners();
    };
  }

  Future<void> tryAutoLogin() async {
    if (_isInitialized) return;
    _isLoading = true;
    notifyListeners();

    try {
      final api = ApiService();
      final savedUser = await api.getSavedUserPayload();
      final hasAccessToken = await api.getAccessToken() != null;
      final hasRefreshToken = await api.getRefreshToken() != null;

      if (savedUser != null && hasAccessToken && hasRefreshToken) {
        _currentUser = UserProfile.fromJson(savedUser);
      }
    } catch (e) {
      debugPrint('Auto-login error: $e');
    } finally {
      _isInitialized = true;
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final api = ApiService();
      final response = await api.post('/api/v1/auth/login', body: {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final accessToken = data['accessToken'] as String;
        final refreshToken = data['refreshToken'] as String;
        final userProfile = UserProfile.fromJson(data);

        await api.saveSession(
          accessToken: accessToken,
          refreshToken: refreshToken,
          userPayload: userProfile.toJson(),
        );

        _currentUser = userProfile;
      } else {
        String message = 'Login failed';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            message = errorData['message'] as String;
          }
        } catch (_) {}
        throw Exception(message);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String contactNumber,
    required String role,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final api = ApiService();
      final response = await api.post('/api/v1/auth/register', body: {
        'name': name,
        'email': email,
        'password': password,
        'contactNumber': contactNumber,
        'role': role,
      });

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final accessToken = data['accessToken'] as String;
        final refreshToken = data['refreshToken'] as String;
        final userProfile = UserProfile.fromJson(data);

        await api.saveSession(
          accessToken: accessToken,
          refreshToken: refreshToken,
          userPayload: userProfile.toJson(),
        );

        _currentUser = userProfile;
      } else {
        String message = 'Registration failed';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData is Map && errorData.containsKey('message')) {
            message = errorData['message'] as String;
          }
        } catch (_) {}
        throw Exception(message);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      final api = ApiService();
      await api.post('/api/v1/auth/logout').timeout(
        const Duration(seconds: 3),
        onTimeout: () => http.Response('', 204),
      );
    } catch (e) {
      debugPrint('Logout server-side notification error: $e');
    } finally {
      await ApiService().clearSession();
      _currentUser = null;
      _isLoading = false;
      notifyListeners();
    }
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
