import 'package:flutter/material.dart';
import '../models/property.dart';
import '../theme/app_theme.dart';
import 'property_details_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with SingleTickerProviderStateMixin {
  late PageController _pageController;
  int _selectedIndex = 1; // Default to Serenity Premium Studios (index 1 in map items)
  
  // Custom list of properties on the map
  final List<Property> _mapProperties = [
    mockProperties[3], // The Urban Nest PG (₹11.5k)
    mockProperties[4], // Serenity Premium Studios (₹15.5k)
    mockProperties[5], // Green Leaf Hostel (₹9.0k)
    mockProperties[1], // Indigo Suites (₹18.0k)
  ];

  // Coordinates for mock markers relative to size
  final List<Offset> _markerPositions = [
    const Offset(0.25, 0.30), // Top Left
    const Offset(0.50, 0.48), // Center (Active)
    const Offset(0.78, 0.38), // Top Right
    const Offset(0.35, 0.65), // Bottom Left
  ];

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85, initialPage: _selectedIndex);
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _onMarkerTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Styled Map Background Custom Painter
          Positioned.fill(
            child: CustomPaint(
              painter: MapBackgroundPainter(),
            ),
          ),
          
          // Soft Map overlay
          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.2)),
          ),

          // Custom Markers Layer
          ...List.generate(_mapProperties.length, (index) {
            final position = _markerPositions[index];
            final property = _mapProperties[index];
            final isActive = _selectedIndex == index;
            
            return Positioned(
              left: size.width * position.dx - 40, // Centering adjustments
              top: size.height * position.dy - 40,
              child: GestureDetector(
                onTap: () => _onMarkerTap(index),
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  clipBehavior: Clip.none,
                  children: [
                    // Active Marker Pulse animation
                    if (isActive)
                      Positioned(
                        bottom: -4,
                        child: AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Container(
                              width: 32 * _pulseController.value,
                              height: 16 * _pulseController.value,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primaryContainer.withOpacity(0.3 * (1 - _pulseController.value)),
                              ),
                            );
                          },
                        ),
                      ),
                      
                    // Tag bubble
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.primaryContainer : AppColors.primary,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: isActive ? AppTheme.shadowLevel2 : AppTheme.shadowLevel1,
                            border: isActive ? Border.all(color: AppColors.onPrimaryContainer, width: 1.5) : null,
                          ),
                          child: Text(
                            '₹${(property.price / 1000).toStringAsFixed(1)}k',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: isActive ? 13 : 11,
                            ),
                          ),
                        ),
                        // Custom Triangle pointer
                        Container(
                          width: 12,
                          height: 8,
                          child: CustomPaint(
                            painter: TrianglePainter(
                              color: isActive ? AppColors.primaryContainer : AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),

          // Top Controls (Search & View Toggle)
          Positioned(
            top: 48,
            left: 20,
            right: 20,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLowest,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: AppTheme.shadowLevel2,
                      border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: AppColors.onSurfaceVariant),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Koramangala, Bangalore',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const VerticalDivider(width: 20, thickness: 0.5, indent: 14, endIndent: 14),
                        const Icon(Icons.tune, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLowest,
                    shape: BoxShape.circle,
                    boxShadow: AppTheme.shadowLevel2,
                    border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                  ),
                  child: const Icon(Icons.format_list_bulleted, color: AppColors.primary),
                ),
              ],
            ),
          ),

          // Bottom Card Carousel
          Positioned(
            left: 0,
            right: 0,
            bottom: 24,
            height: 155,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              itemCount: _mapProperties.length,
              itemBuilder: (context, index) {
                final property = _mapProperties[index];
                final isActive = _selectedIndex == index;
                
                return _buildCarouselCard(property, isActive);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselCard(Property property, bool isActive) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PropertyDetailsScreen(property: property),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        margin: EdgeInsets.symmetric(
          horizontal: 8.0, 
          vertical: isActive ? 2.0 : 10.0,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(20),
          border: isActive ? Border.all(color: AppColors.primaryContainer, width: 2) : null,
          boxShadow: isActive ? AppTheme.shadowLevel2 : AppTheme.shadowLevel1,
        ),
        child: Row(
          children: [
            // Image
            Container(
              width: 110,
              height: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
                child: Image.network(
                  property.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, _, __) => Container(
                    color: AppColors.surfaceContainerHigh,
                    child: const Icon(Icons.home_work_outlined, color: AppColors.outline),
                  ),
                ),
              ),
            ),
            
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            property.type,
                            style: theme.textTheme.labelSmall?.copyWith(fontSize: 9),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star, color: AppColors.warning, size: 12),
                            const SizedBox(width: 2),
                            Text(
                              property.rating.toString(),
                              style: theme.textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      property.title,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: AppColors.secondary, size: 12),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            property.location.split(',')[0],
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        text: '₹${property.price.toInt()}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        children: const [
                          TextSpan(
                            text: '/mo',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.normal,
                              color: AppColors.onSurfaceVariant,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Stylized vector map backgrounds Custom Painter
class MapBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Background land color (Off-white)
    paint.color = const Color(0xFFF1F2F4);
    canvas.drawRect(Offset.zero & size, paint);

    // Parks (Pale Green)
    paint.color = const Color(0xFFE2F0D9);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(20, 100, 120, 80), const Radius.circular(20)), paint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width - 150, 450, 130, 100), const Radius.circular(25)), paint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(40, 520, 100, 120), const Radius.circular(15)), paint);

    // River (Soft blue)
    paint.color = const Color(0xFFD6E4F0);
    final path = Path()
      ..moveTo(0, size.height * 0.1)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.15, size.width * 0.6, size.height * 0.05)
      ..quadraticBezierTo(size.width * 0.8, size.height * 0.02, size.width, size.height * 0.08)
      ..lineTo(size.width, size.height * 0.12)
      ..quadraticBezierTo(size.width * 0.8, size.height * 0.06, size.width * 0.6, size.height * 0.09)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.19, 0, size.height * 0.14)
      ..close();
    canvas.drawPath(path, paint);

    // Roads (Light grey)
    paint.color = Colors.white;
    paint.style = PaintingStyle.stroke;
    
    // Main Highway
    paint.strokeWidth = 24;
    canvas.drawLine(Offset(0, size.height * 0.5), Offset(size.width, size.height * 0.45), paint);
    
    // Secondary streets
    paint.strokeWidth = 14;
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width * 0.35, size.height), paint);
    canvas.drawLine(Offset(size.width * 0.7, 0), Offset(size.width * 0.65, size.height), paint);
    
    paint.strokeWidth = 10;
    canvas.drawLine(Offset(0, size.height * 0.28), Offset(size.width, size.height * 0.28), paint);
    canvas.drawLine(Offset(0, size.height * 0.75), Offset(size.width, size.height * 0.75), paint);

    // Minor lanes
    paint.strokeWidth = 6;
    canvas.drawLine(Offset(size.width * 0.1, size.height * 0.5), Offset(size.width * 0.1, size.height * 0.28), paint);
    canvas.drawLine(Offset(size.width * 0.5, size.height * 0.47), Offset(size.width * 0.5, size.height * 0.75), paint);
    canvas.drawLine(Offset(size.width * 0.85, size.height * 0.46), Offset(size.width * 0.85, size.height * 0.28), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Arrow/Pointer pointer for markers
class TrianglePainter extends CustomPainter {
  final Color color;
  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
