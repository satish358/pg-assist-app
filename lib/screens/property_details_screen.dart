import 'package:flutter/material.dart';
import '../models/property.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import 'main_navigation_screen.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final Property property;
  const PropertyDetailsScreen({super.key, required this.property});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  int _activeImageIndex = 0;
  String _selectedRoomType = "";

  @override
  void initState() {
    super.initState();
    // Default select double sharing or first available
    if (widget.property.roomTypes.isNotEmpty) {
      _selectedRoomType = widget.property.roomTypes.keys.first;
    }
  }

  void _handleBooking() {
    // Add to bookings state
    final today = DateTime.now();
    final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    final dateString = "${today.day} ${months[today.month - 1]} ${today.year}";
    
    AppState().addBooking(
      widget.property,
      dateString,
      "6 Months",
    );

    // Show beautiful success dialog
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierLabel: "Booking Confirmed",
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        final theme = Theme.of(context);
        return ScaleTransition(
          scale: anim1,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.0),
            ),
            contentPadding: const EdgeInsets.all(24),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: AppColors.successContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Booking Request Sent!',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  'Your booking request for ${widget.property.title} has been sent successfully. The owner will contact you shortly.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // Navigate to Bookings Tab in Main Shell
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigationScreen(initialIndex: 2),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('GO TO MY BOOKINGS'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final property = widget.property;

    return Scaffold(
      body: Stack(
        children: [
          // Scrollable details content
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 110.0), // Padding to avoid overlap with bottom action bar
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Image Slider / Hero Area
                  Stack(
                    children: [
                      Container(
                        height: 350,
                        width: double.infinity,
                        child: PageView.builder(
                          onPageChanged: (index) {
                            setState(() {
                              _activeImageIndex = index;
                            });
                          },
                          itemCount: 3, // Mocking 3 slide images
                          itemBuilder: (context, index) {
                            return Image.network(
                              property.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, _, __) => Container(
                                color: AppColors.surfaceContainerHigh,
                                child: const Icon(Icons.home_work_outlined, size: 60),
                              ),
                            );
                          },
                        ),
                      ),
                      // Back Button Overlay
                      Positioned(
                        top: 48,
                        left: 16,
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.85),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                      // Custom image dots overlay
                      Positioned(
                        bottom: 16,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (index) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.symmetric(horizontal: 4.0),
                              width: _activeImageIndex == index ? 16 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: _activeImageIndex == index 
                                  ? AppColors.surfaceLowest 
                                  : AppColors.surfaceLowest.withOpacity(0.5),
                              ),
                            );
                          }),
                        ),
                      ),
                      // Gender/Type tag overlay
                      Positioned(
                        top: 48,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLowest.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: AppTheme.shadowLevel1,
                          ),
                          child: Text(
                            property.type,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Content details
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Title & Rating
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                property.title,
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  color: AppColors.primary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, color: AppColors.warning, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    property.rating.toString(),
                                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Location
                        Row(
                          children: [
                            const Icon(Icons.location_on, color: AppColors.outline, size: 16),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                property.location,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Beds left warning tag
                        if (property.bedsLeftMessage.isNotEmpty)
                          Row(
                            children: [
                              const Icon(Icons.check_circle_outline, color: AppColors.success, size: 16),
                              const SizedBox(width: 6),
                              Text(
                                property.bedsLeftMessage,
                                style: const TextStyle(
                                  color: AppColors.success,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 20),
                        const Divider(color: AppColors.surfaceContainerLow, height: 1),
                        const SizedBox(height: 20),

                        // Amenities Section
                        Text(
                          'Amenities',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 76,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: property.amenities.length,
                            itemBuilder: (context, index) {
                              final amenity = property.amenities[index];
                              return _buildAmenityCard(amenity);
                            },
                          ),
                        ),
                        const SizedBox(height: 24),

                        // About Section
                        Text(
                          'About this property',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          property.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Room Types / Pricing Options
                        Text(
                          'Room Types',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          children: property.roomTypes.entries.map((entry) {
                            final typeName = entry.key;
                            final priceVal = entry.value;
                            // Mocking "Single Room" sold out for Elite Boys PG (id: prop_3)
                            final isSoldOut = property.id == "prop_3" && typeName == "Single Room";

                            return _buildRoomTypeCard(typeName, priceVal, isSoldOut);
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Sticky Fixed Bottom Action Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 36),
              decoration: BoxDecoration(
                color: AppColors.surfaceLowest,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF280357).withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -6),
                  ),
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
              ),
              child: Row(
                children: [
                  // Contact Owner
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryContainer.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.call, color: AppColors.primary),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Request Booking
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleBooking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26.0),
                        ),
                      ),
                      child: const Text(
                        'REQUEST BOOKING',
                        style: TextStyle(letterSpacing: 1.0, fontWeight: FontWeight.bold),
                      ),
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

  Widget _buildAmenityCard(String amenity) {
    IconData iconData = Icons.wifi;
    switch (amenity.toLowerCase()) {
      case 'wifi':
        iconData = Icons.wifi;
        break;
      case 'ac':
        iconData = Icons.ac_unit;
        break;
      case 'laundry':
        iconData = Icons.local_laundry_service;
        break;
      case 'cctv':
        iconData = Icons.videocam;
        break;
      case 'meals':
        iconData = Icons.restaurant;
        break;
      case 'gym':
        iconData = Icons.fitness_center;
        break;
      case 'balcony':
        iconData = Icons.balcony;
        break;
      default:
        iconData = Icons.check_circle_outline;
    }
    
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12.0),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(iconData, color: AppColors.primary, size: 22),
          const SizedBox(height: 6),
          Text(
            amenity,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomTypeCard(String typeName, double price, bool isSoldOut) {
    final isSelected = _selectedRoomType == typeName && !isSoldOut;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: isSoldOut ? null : () => setState(() => _selectedRoomType = typeName),
      child: Opacity(
        opacity: isSoldOut ? 0.6 : 1.0,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.surfaceLowest : AppColors.surfaceLowest,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: isSelected 
                ? AppColors.primaryContainer 
                : AppColors.outlineVariant.withOpacity(0.3),
              width: isSelected ? 2.0 : 1.0,
            ),
            boxShadow: isSelected ? AppTheme.shadowLevel2 : AppTheme.shadowLevel1,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          typeName,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSoldOut ? AppColors.onSurfaceVariant : AppColors.primary,
                          ),
                        ),
                        if (typeName.contains("Double") && !isSoldOut) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryContainer,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Popular',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ]
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Room details tags
                    Row(
                      children: [
                        const Icon(Icons.check, color: AppColors.primary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'Attached Washroom',
                          style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isSoldOut ? AppColors.onSurfaceVariant : AppColors.onSurface,
                    ),
                  ),
                  Text(
                    isSoldOut ? 'Sold Out' : '/mo',
                    style: TextStyle(
                      fontSize: 10,
                      color: isSoldOut ? AppColors.error : AppColors.onSurfaceVariant,
                      fontWeight: isSoldOut ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
