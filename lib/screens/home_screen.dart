import 'package:flutter/material.dart';
import '../models/property.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import 'property_details_screen.dart';
import 'filter_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onNavigateToSearch;
  const HomeScreen({super.key, required this.onNavigateToSearch});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = "PG/Hostel";
  final AppState _appState = AppState();

  @override
  void initState() {
    super.initState();
    _appState.addListener(_onAppStateChanged);
  }

  @override
  void dispose() {
    _appState.removeListener(_onAppStateChanged);
    super.dispose();
  }

  void _onAppStateChanged() {
    if (mounted) setState(() {});
  }

  List<Property> get _filteredProperties {
    return mockProperties.where((prop) {
      // Filter by category selection
      if (_selectedCategory == "PG/Hostel" && prop.type != "PG" && prop.type != "Boys PG" && prop.type != "Hostel") {
        return false;
      }
      if (_selectedCategory == "Rentals" && prop.type != "Rental" && prop.type != "Studio") {
        return false;
      }
      // Farm house category doesn't have mock listings, so return empty or all
      if (_selectedCategory == "Farm Houses") {
        return false;
      }
      
      // Filter by appState filters
      if (_appState.selectedPropertyType != "All") {
        if (_appState.selectedPropertyType == "PG / Co-living" && prop.type != "PG" && prop.type != "Boys PG" && prop.type != "Hostel") return false;
        if (_appState.selectedPropertyType == "Rental Apartment" && prop.type != "Rental" && prop.type != "Studio") return false;
      }
      if (prop.price < _appState.priceRange.start || prop.price > _appState.priceRange.end) {
        return false;
      }
      if (_appState.selectedOccupancy != "All") {
        if (prop.occupancy != _appState.selectedOccupancy) return false;
      }
      if (_appState.selectedGenderPreference != "All") {
        if (prop.genderPreference != _appState.selectedGenderPreference) return false;
      }
      return true;
    }).toList();
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FilterBottomSheet(),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            const Icon(Icons.location_on, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              'STAY FIND',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headline
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: RichText(
                text: TextSpan(
                  text: 'Find your next ',
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: AppColors.onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                  children: const [
                    TextSpan(
                      text: 'stay',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ),

            // Search & Filter Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLowest,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: AppTheme.shadowLevel1,
                      ),
                      child: TextField(
                        readOnly: true,
                        onTap: widget.onNavigateToSearch,
                        decoration: InputDecoration(
                          hintText: 'Where are you moving?',
                          prefixIcon: const Icon(Icons.search, color: AppColors.outline),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: _showFilterSheet,
                    child: Container(
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.tune,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Categories Row
            const SizedBox(height: 16),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20.0),
                children: [
                  _buildCategoryCard(
                    title: "PG/Hostel",
                    icon: Icons.apartment,
                    bgColor: AppColors.primaryContainer.withOpacity(0.15),
                    iconColor: AppColors.primary,
                  ),
                  _buildCategoryCard(
                    title: "Rentals",
                    icon: Icons.key,
                    bgColor: AppColors.secondaryContainer.withOpacity(0.5),
                    iconColor: AppColors.primary,
                  ),
                  _buildCategoryCard(
                    title: "Farm Houses",
                    icon: Icons.villa,
                    bgColor: const Color(0xFFE8F5E9),
                    iconColor: const Color(0xFF2E7D32),
                  ),
                  _buildCategoryCard(
                    title: "Trending",
                    icon: Icons.local_fire_department,
                    bgColor: AppColors.errorContainer,
                    iconColor: AppColors.error,
                  ),
                ],
              ),
            ),

            // Featured Stays Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Stays',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('View All'),
                  ),
                ],
              ),
            ),

            // Featured Stays List
            _filteredProperties.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        children: [
                          Icon(Icons.search_off, size: 48, color: AppColors.outlineVariant),
                          const SizedBox(height: 12),
                          const Text(
                            'No properties match your active filters.',
                            style: TextStyle(color: AppColors.onSurfaceVariant),
                          ),
                          TextButton(
                            onPressed: () => setState(() => _appState.resetFilters()),
                            child: const Text('Clear Filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    itemCount: _filteredProperties.length,
                    itemBuilder: (context, index) {
                      final property = _filteredProperties[index];
                      return _buildPropertyCard(property);
                    },
                  ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
  }) {
    final isSelected = _selectedCategory == title;
    
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = title),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 100,
        margin: const EdgeInsets.only(right: 12.0, bottom: 8.0, top: 4.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(16.0),
          border: isSelected ? Border.all(color: AppColors.primary.withOpacity(0.3), width: 1.5) : null,
          boxShadow: AppTheme.shadowLevel1,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bgColor,
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: AppColors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyCard(Property property) {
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
      child: Container(
        margin: const EdgeInsets.only(bottom: 20.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: AppTheme.shadowLevel1,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image Area
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
                  child: Image.network(
                    property.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => Container(
                      height: 180,
                      color: AppColors.surfaceContainerHigh,
                      child: const Icon(Icons.home_work_outlined, size: 40, color: AppColors.outline),
                    ),
                  ),
                ),
                // Category Chip top right
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLowest.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      property.type,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Status Chip bottom left
                Positioned(
                  bottom: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xE6E8F5E9),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Available',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Bookmark top left
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceLowest.withOpacity(0.9),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      size: 18,
                      color: AppColors.outlineVariant,
                    ),
                  ),
                )
              ],
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          property.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: AppColors.warning, size: 16),
                          const SizedBox(width: 2),
                          Text(
                            property.rating.toString(),
                            style: theme.textTheme.labelLarge,
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppColors.secondary, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        property.location,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Amenities chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: property.amenities.take(3).map((amenity) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          amenity,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.surfaceContainerHigh, height: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: '₹${property.price.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: AppColors.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                          children: const [
                            TextSpan(
                              text: ' /mo',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                                color: AppColors.onSurfaceVariant,
                              ),
                            )
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward, color: AppColors.primary, size: 18),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
