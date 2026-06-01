import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  final AppState _appState = AppState();
  
  late String _tempPropertyType;
  late RangeValues _tempPriceRange;
  late String _tempOccupancy;
  late String _tempGenderPreference;
  late List<String> _tempAmenities;

  @override
  void initState() {
    super.initState();
    _tempPropertyType = _appState.selectedPropertyType;
    _tempPriceRange = _appState.priceRange;
    _tempOccupancy = _appState.selectedOccupancy;
    _tempGenderPreference = _appState.selectedGenderPreference;
    _tempAmenities = List.from(_appState.selectedAmenities);
  }

  void _applyFilters() {
    _appState.updateFilters(
      type: _tempPropertyType,
      price: _tempPriceRange,
      occupancy: _tempOccupancy,
      gender: _tempGenderPreference,
      amenities: _tempAmenities,
    );
    Navigator.pop(context);
  }

  void _clearFilters() {
    setState(() {
      _tempPropertyType = "All";
      _tempPriceRange = const RangeValues(8000, 25000);
      _tempOccupancy = "All";
      _tempGenderPreference = "All";
      _tempAmenities.clear();
    });
  }

  void _toggleAmenity(String amenity) {
    setState(() {
      if (_tempAmenities.contains(amenity)) {
        _tempAmenities.remove(amenity);
      } else {
        _tempAmenities.add(amenity);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height * 0.85,
      decoration: const BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 48,
              height: 5,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.tune, color: AppColors.onSurface),
                    const SizedBox(width: 8),
                    Text(
                      'Filters',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.outline),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
          ),
          const Divider(color: AppColors.surfaceContainerHigh, height: 1),

          // Content scroll area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Property Type
                  _buildSectionHeader("Property Type"),
                  Wrap(
                    spacing: 8,
                    children: [
                      _buildSelectableChip("All", _tempPropertyType, (val) => setState(() => _tempPropertyType = val)),
                      _buildSelectableChip("PG / Co-living", _tempPropertyType, (val) => setState(() => _tempPropertyType = val)),
                      _buildSelectableChip("Rental Apartment", _tempPropertyType, (val) => setState(() => _tempPropertyType = val)),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Price Range
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSectionHeader("Price Range"),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Monthly',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  RangeSlider(
                    values: _tempPriceRange,
                    min: 5000,
                    max: 30000,
                    divisions: 25,
                    activeColor: AppColors.primary,
                    inactiveColor: AppColors.surfaceContainerHigh,
                    labels: RangeLabels(
                      '₹${_tempPriceRange.start.toInt()}',
                      '₹${_tempPriceRange.end.toInt()}',
                    ),
                    onChanged: (val) {
                      setState(() => _tempPriceRange = val);
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Min: ₹${_tempPriceRange.start.toInt()}',
                        style: theme.textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                      Text(
                        'Max: ₹${_tempPriceRange.end.toInt()}',
                        style: theme.textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Occupancy
                  _buildSectionHeader("Occupancy"),
                  Row(
                    children: [
                      Expanded(
                        child: _buildIconButtonCard(
                          label: "Single",
                          icon: Icons.person_outline,
                          isSelected: _tempOccupancy == "Single",
                          onTap: () => setState(() => _tempOccupancy = "Single"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildIconButtonCard(
                          label: "Double",
                          icon: Icons.group_outlined,
                          isSelected: _tempOccupancy == "Double",
                          onTap: () => setState(() => _tempOccupancy = "Double"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildIconButtonCard(
                          label: "Triple+",
                          icon: Icons.groups_outlined,
                          isSelected: _tempOccupancy == "Triple",
                          onTap: () => setState(() => _tempOccupancy = "Triple"),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Gender Preference
                  _buildSectionHeader("Gender Preference"),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    padding: const EdgeInsets.all(4.0),
                    child: Row(
                      children: [
                        _buildSegmentButton("Boys", _tempGenderPreference == "Boys", () => setState(() => _tempGenderPreference = "Boys")),
                        _buildSegmentButton("Girls", _tempGenderPreference == "Girls", () => setState(() => _tempGenderPreference = "Girls")),
                        _buildSegmentButton("Unisex", _tempGenderPreference == "Unisex", () => setState(() => _tempGenderPreference = "Unisex")),
                        _buildSegmentButton("All", _tempGenderPreference == "All", () => setState(() => _tempGenderPreference = "All")),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Amenities
                  _buildSectionHeader("Amenities"),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 3.0,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    children: [
                      _buildAmenityButton("WiFi", Icons.wifi),
                      _buildAmenityButton("AC", Icons.ac_unit),
                      _buildAmenityButton("Laundry", Icons.local_laundry_service),
                      _buildAmenityButton("Meals", Icons.restaurant),
                      _buildAmenityButton("Gym", Icons.fitness_center),
                      _buildAmenityButton("Balcony", Icons.balcony),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Bottom Action Bar
          const Divider(color: AppColors.surfaceContainerHigh, height: 1),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            color: AppColors.surfaceLowest,
            child: Row(
              children: [
                TextButton(
                  onPressed: _clearFilters,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                  child: const Text('Clear All'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Apply Filters'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 16),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.onSurface,
        ),
      ),
    );
  }

  Widget _buildSelectableChip(String label, String groupValue, ValueChanged<String> onChanged) {
    final isSelected = groupValue == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onChanged(label),
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surfaceLowest,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      side: BorderSide(
        color: isSelected ? Colors.transparent : AppColors.outlineVariant,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget _buildIconButtonCard({
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.outlineVariant,
          ),
          boxShadow: isSelected ? AppTheme.shadowLevel1 : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.secondary,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentButton(String label, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.surfaceLowest : Colors.transparent,
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: isSelected ? AppTheme.shadowLevel1 : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmenityButton(String label, IconData icon) {
    final isSelected = _tempAmenities.contains(label);
    
    return InkWell(
      onTap: () => _toggleAmenity(label),
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryContainer : AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.outline,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
