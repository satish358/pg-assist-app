import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'main_navigation_screen.dart';

class OwnerOnboardingScreen extends StatefulWidget {
  const OwnerOnboardingScreen({super.key});

  @override
  State<OwnerOnboardingScreen> createState() => _OwnerOnboardingScreenState();
}

class _OwnerOnboardingScreenState extends State<OwnerOnboardingScreen> {
  bool _hasIdCard = true; // Start with one file uploaded as a demonstration
  bool _hasPropertyDoc = false;
  bool _isUploadingId = false;
  bool _isUploadingProp = false;

  void _submit() {
    // Show a success bottom sheet / dialog and navigate
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: AppColors.success,
                size: 36,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Documents Submitted!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Verification usually takes 1-2 business days. In the meantime, you can explore the dashboard and set up your profile.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // close sheet
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
                  (route) => false,
                );
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('GO TO DASHBOARD'),
                  SizedBox(width: 8),
                  Icon(Icons.dashboard_outlined, size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _mockUploadId() async {
    setState(() {
      _isUploadingId = true;
    });
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        _isUploadingId = false;
        _hasIdCard = true;
      });
    }
  }

  Future<void> _mockUploadProp() async {
    setState(() {
      _isUploadingProp = true;
    });
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        _isUploadingProp = false;
        _hasPropertyDoc = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurfaceVariant),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'STAY FIND',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: AppColors.primary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header & Progress Indicator
              Text(
                'Partner with us',
                style: theme.textTheme.headlineLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Complete these steps to list your property and start hosting.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),

              // Step indicators
              _buildProgressSteps(context),
              const SizedBox(height: 32),

              // Layout switcher (Desktop side-by-side or Mobile list)
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          _buildIdentityProofSection(context),
                          const SizedBox(height: 24),
                          _buildPropertyOwnershipSection(context),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 1,
                      child: _buildSidebarSection(context),
                    ),
                  ],
                )
              else ...[
                _buildIdentityProofSection(context),
                const SizedBox(height: 24),
                _buildPropertyOwnershipSection(context),
                const SizedBox(height: 32),
                _buildSidebarSection(context),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSteps(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            // Step 1: Basic Info
            _buildStepIcon(
              isCompleted: true,
              label: 'Basic Info',
              child: const Icon(Icons.check, size: 16, color: Colors.white),
            ),
            _buildStepDivider(isActive: true),
            // Step 2: Documents
            _buildStepIcon(
              isActive: true,
              isCompleted: false,
              label: 'Documents',
              child: const Text('2', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            _buildStepDivider(isActive: false),
            // Step 3: Verification
            _buildStepIcon(
              isActive: false,
              isCompleted: false,
              label: 'Verification',
              child: const Text('3', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.outline)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStepIcon({
    bool isActive = false,
    bool isCompleted = false,
    required String label,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    Color bgColor = AppColors.surfaceContainerHighest;
    if (isCompleted || isActive) {
      bgColor = AppColors.primary;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            if (isActive)
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(0.15),
                ),
              ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bgColor,
              ),
              alignment: Alignment.center,
              child: child,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: (isActive || isCompleted) ? AppColors.primary : AppColors.outline,
            fontWeight: (isActive || isCompleted) ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStepDivider({required bool isActive}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Container(
          height: 2,
          color: isActive ? AppColors.primary : AppColors.outlineVariant,
        ),
      ),
    );
  }

  Widget _buildIdentityProofSection(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.shadowLevel1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.badge_outlined, color: AppColors.primary),
              const SizedBox(width: 10),
              Text(
                'Identity Proof',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Please upload a valid government-issued ID (Aadhar, Passport, or Driving License).',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),

          // Upload card
          InkWell(
            onTap: _isUploadingId ? null : _mockUploadId,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                border: Border.all(color: AppColors.outlineVariant, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  if (_isUploadingId)
                    const CircularProgressIndicator(color: AppColors.primary)
                  else ...[
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceLowest,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.cloud_upload_outlined, color: AppColors.secondary, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Click to upload or drag and drop',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'SVG, PNG, JPG or PDF (max. 5MB)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: _mockUploadId,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.secondaryContainer,
                        side: BorderSide.none,
                        foregroundColor: AppColors.primary,
                        minimumSize: const Size(140, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: const Text('Browse Files'),
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Mock uploaded item
          if (_hasIdCard) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.description_outlined, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'aadhar_card_front.jpg',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          '1.2 MB',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: AppColors.error),
                    onPressed: () {
                      setState(() {
                        _hasIdCard = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPropertyOwnershipSection(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.shadowLevel1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.home_work_outlined, color: AppColors.primary),
              const SizedBox(width: 10),
              Text(
                'Property Ownership',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Upload recent utility bills, property tax receipts, or the sales deed to verify ownership.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),

          // Upload card
          InkWell(
            onTap: _isUploadingProp ? null : _mockUploadProp,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                border: Border.all(color: AppColors.outlineVariant, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  if (_isUploadingProp)
                    const CircularProgressIndicator(color: AppColors.primary)
                  else ...[
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceLowest,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.home_work_outlined, color: AppColors.secondary, size: 28),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Click to upload or drag and drop',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Multiple files allowed. PDF or JPG (max. 10MB total)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.outline,
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: _mockUploadProp,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.secondaryContainer,
                        side: BorderSide.none,
                        foregroundColor: AppColors.primary,
                        minimumSize: const Size(140, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: const Text('Browse Files'),
                    ),
                  ],
                ],
              ),
            ),
          ),

          if (_hasPropertyDoc) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.description_outlined, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'property_deed_utility.pdf',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          '3.4 MB',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: AppColors.error),
                    onPressed: () {
                      setState(() {
                        _hasPropertyDoc = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSidebarSection(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.shadowLevel1,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Why we need this',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 20),

          _buildInfoItem(
            context,
            icon: Icons.verified_user_outlined,
            title: 'Trust & Safety',
            description: 'We verify all hosts to maintain a secure community for our guests.',
          ),
          const Divider(height: 24, color: AppColors.surfaceContainerLow),
          _buildInfoItem(
            context,
            icon: Icons.gavel_outlined,
            title: 'Legal Compliance',
            description: 'Ensures your listings comply with local regulations and tax requirements.',
          ),
          const Divider(height: 24, color: AppColors.surfaceContainerLow),
          _buildInfoItem(
            context,
            icon: Icons.lock_outline,
            title: 'Data Privacy',
            description: 'Your documents are encrypted and stored securely. They are never shared publicly.',
          ),

          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: (_hasIdCard) ? _submit : null,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('SUBMIT FOR VERIFICATION'),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Verification usually takes 1-2 business days.',
              style: TextStyle(
                color: AppColors.outline,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
