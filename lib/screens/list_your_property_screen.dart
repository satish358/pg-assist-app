import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ListYourPropertyScreen extends StatefulWidget {
  const ListYourPropertyScreen({super.key});

  @override
  State<ListYourPropertyScreen> createState() => _ListYourPropertyScreenState();
}

class _ListYourPropertyScreenState extends State<ListYourPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();

  String _selectedType = 'pg'; // pg, rental, farmhouse

  // Amenities states
  final Map<String, Map<String, dynamic>> _amenities = {
    'wifi': {'label': 'Free WiFi', 'icon': Icons.wifi, 'checked': true},
    'ac': {'label': 'Air Conditioning', 'icon': Icons.ac_unit, 'checked': false},
    'laundry': {'label': 'Laundry', 'icon': Icons.local_laundry_service, 'checked': false},
    'meals': {'label': 'Meals Included', 'icon': Icons.restaurant, 'checked': false},
    'cleaning': {'label': 'Daily Cleaning', 'icon': Icons.cleaning_services, 'checked': false},
    'cctv': {'label': 'CCTV Security', 'icon': Icons.videocam, 'checked': true},
  };

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${_nameController.text} listing created successfully!'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context); // Go back to the dashboard/properties page
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surfaceLowest,
        elevation: 0.5,
        scrolledUnderElevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurfaceVariant),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add Property',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Step header
                Text(
                  'Step 1 of 3',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Let's start with the basics",
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Provide the fundamental details about your listing to help tenants find you.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),

                // Section 1: Basic Details Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLowest,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppTheme.shadowLevel1,
                    border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Property Name
                      Text(
                        'Property Name',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: 'e.g. Sunrise PG, Green Valley Villa',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the property name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Property Type
                      Text(
                        'Property Type',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildTypeCard(
                            context,
                            id: 'pg',
                            icon: Icons.apartment,
                            label: 'PG',
                          ),
                          const SizedBox(width: 12),
                          _buildTypeCard(
                            context,
                            id: 'rental',
                            icon: Icons.house,
                            label: 'Rental',
                          ),
                          const SizedBox(width: 12),
                          _buildTypeCard(
                            context,
                            id: 'farmhouse',
                            icon: Icons.nature_people,
                            label: 'Farm House',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Location
                      Text(
                        'Location / Address',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _locationController,
                        decoration: const InputDecoration(
                          hintText: 'Enter neighborhood or full address',
                          prefixIcon: Icon(Icons.location_on_outlined, color: AppColors.outline),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the location address';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Section 2: Upload Photos Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upload Photos',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      'Max 10 files',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Upload Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    border: Border.all(color: AppColors.primaryContainer.withOpacity(0.3), style: BorderStyle.solid),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: AppColors.secondaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.cloud_upload_outlined, color: AppColors.primary, size: 32),
                      ),
                      const SizedBox(height: 16),
                      RichText(
                        text: TextSpan(
                          style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.onSurface),
                          children: const [
                            TextSpan(text: 'Click to upload ', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                            TextSpan(text: 'or drag and drop'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'SVG, PNG, JPG or GIF (max. 5MB)',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Section 3: Amenities
                Text(
                  'Amenities provided',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Select all that apply to your property.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),

                // Checklist wrap chips
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _amenities.keys.map((key) {
                    final item = _amenities[key]!;
                    final bool checked = item['checked'];
                    final String label = item['label'];
                    final IconData icon = item['icon'];

                    return FilterChip(
                      selected: checked,
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: 18, color: checked ? AppColors.primary : AppColors.onSurfaceVariant),
                          const SizedBox(width: 8),
                          Text(label),
                        ],
                      ),
                      onSelected: (bool selected) {
                        setState(() {
                          _amenities[key]!['checked'] = selected;
                        });
                      },
                      selectedColor: AppColors.secondaryContainer,
                      checkmarkColor: AppColors.primary,
                      showCheckmark: false,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: checked ? AppColors.primary : AppColors.outlineVariant,
                          width: 1,
                        ),
                      ),
                      backgroundColor: AppColors.surfaceLowest,
                      labelStyle: theme.textTheme.bodySmall?.copyWith(
                        color: checked ? AppColors.primary : AppColors.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 100), // spacing for bottom bar
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          border: const Border(top: BorderSide(color: AppColors.outlineVariant, width: 0.5)),
          boxShadow: AppTheme.shadowLevel1,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.onSurfaceVariant,
                  side: BorderSide.none,
                ),
                child: const Text('Save Draft'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _submit,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('CONTINUE'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeCard(
    BuildContext context, {
    required String id,
    required IconData icon,
    required String label,
  }) {
    final theme = Theme.of(context);
    final isSelected = _selectedType == id;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedType = id;
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.secondaryContainer : AppColors.surfaceLowest,
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.outlineVariant,
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 28,
                color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
