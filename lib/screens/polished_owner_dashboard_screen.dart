import 'package:flutter/material.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import 'list_your_property_screen.dart';

class PolishedOwnerDashboardScreen extends StatefulWidget {
  final VoidCallback? onNavigateToProperties;
  const PolishedOwnerDashboardScreen({super.key, this.onNavigateToProperties});

  @override
  State<PolishedOwnerDashboardScreen> createState() => _PolishedOwnerDashboardScreenState();
}

class _PolishedOwnerDashboardScreenState extends State<PolishedOwnerDashboardScreen> {
  final AppState _appState = AppState();
  
  // State variables for pending applications mock actions
  bool _priyaActionDone = false;
  bool _rahulActionDone = false;

  // State variables for transaction toggles
  bool _anjaliPaid = true;
  bool _deepakPaid = false;
  bool _snehaPaid = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = _appState.currentUser;
    final ownerName = user?.name.split(' ').first ?? 'Sarah';
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    int pendingCount = 0;
    if (!_priyaActionDone) pendingCount++;
    if (!_rahulActionDone) pendingCount++;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: const Icon(Icons.menu, color: AppColors.onSurfaceVariant),
        title: Text(
          'STAY FIND',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: AppColors.onSurfaceVariant),
                onPressed: () {},
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFECDCCC).withOpacity(0.05),
              const Color(0xFFE1E1F5).withOpacity(0.1),
              AppColors.background,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'OWNER CENTRAL',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.onSurfaceVariant.withOpacity(0.7),
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Welcome, $ownerName',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (isDesktop)
                    Row(
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.download, size: 16),
                          label: const Text('Export'),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.surfaceLowest,
                            side: const BorderSide(color: AppColors.outlineVariant),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ListYourPropertyScreen()),
                            );
                          },
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('New Property'),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 24),

              // Quick Actions Scroll
              _buildQuickActions(context),
              const SizedBox(height: 24),

              // Stats Grid
              _buildStatsGrid(context, isDesktop),
              const SizedBox(height: 32),

              // Two columns layout for applications and payments
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildPendingApplications(context, pendingCount),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildTransactionLog(context),
                    ),
                  ],
                )
              else ...[
                _buildPendingApplications(context, pendingCount),
                const SizedBox(height: 32),
                _buildTransactionLog(context),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildQuickActionItem(
            context,
            icon: Icons.add_home_outlined,
            label: 'Add Listing',
            bgColor: AppColors.primary.withOpacity(0.08),
            iconColor: AppColors.primary,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ListYourPropertyScreen()),
              );
            },
          ),
          _buildQuickActionItem(
            context,
            icon: Icons.assessment_outlined,
            label: 'Reports',
            bgColor: AppColors.secondaryContainer.withOpacity(0.5),
            iconColor: AppColors.secondary,
            onTap: () {},
          ),
          _buildQuickActionItem(
            context,
            icon: Icons.forum_outlined,
            label: 'Messages',
            bgColor: AppColors.primary.withOpacity(0.05),
            iconColor: AppColors.primary,
            onTap: () {},
          ),
          _buildQuickActionItem(
            context,
            icon: Icons.help_center_outlined,
            label: 'Support',
            bgColor: AppColors.errorContainer.withOpacity(0.3),
            iconColor: AppColors.error,
            onTap: () {},
          ),
          _buildQuickActionItem(
            context,
            icon: Icons.settings_outlined,
            label: 'Settings',
            bgColor: AppColors.surfaceContainerHigh,
            iconColor: AppColors.onSurfaceVariant,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, bool isDesktop) {
    return GridView.count(
      crossAxisCount: isDesktop ? 4 : 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.3,
      children: [
        _buildStatCard(
          context,
          title: 'Total Listings',
          value: '3',
          trendText: '+1',
          trendColor: AppColors.success,
          icon: Icons.real_estate_agent_outlined,
          iconBg: AppColors.primary.withOpacity(0.05),
          iconColor: AppColors.primary,
          sparklineData: [0.0, 0.4, 0.3, 0.7, 0.5, 0.8, 1.0],
          sparklineColor: AppColors.primary.withOpacity(0.2),
        ),
        _buildStatCard(
          context,
          title: 'Active Bookings',
          value: '12',
          trendText: '12%',
          trendColor: AppColors.success,
          icon: Icons.event_available_outlined,
          iconBg: AppColors.secondaryContainer,
          iconColor: AppColors.secondary,
          sparklineData: [0.2, 0.1, 0.3, 0.5, 0.4, 0.7, 0.9],
          sparklineColor: AppColors.success.withOpacity(0.2),
        ),
        _buildStatCard(
          context,
          title: 'Revenue (Oct)',
          value: '₹1.2L',
          trendText: '8%',
          trendColor: AppColors.onPrimaryContainer,
          icon: Icons.payments_outlined,
          iconBg: Colors.white.withOpacity(0.15),
          iconColor: Colors.white,
          isPremium: true,
          sparklineData: [0.1, 0.3, 0.2, 0.4, 0.6, 0.5, 0.8],
          sparklineColor: Colors.white.withOpacity(0.3),
        ),
        _buildStatCard(
          context,
          title: 'Avg. Rating',
          value: '4.8',
          trendText: 'Stable',
          trendColor: AppColors.onSurfaceVariant,
          icon: Icons.star_outline,
          iconBg: AppColors.secondaryContainer.withOpacity(0.6),
          iconColor: Colors.amber[700]!,
          sparklineData: [], // no sparkline needed
          sparklineColor: Colors.transparent,
          isRating: true,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required String trendText,
    required Color trendColor,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required List<double> sparklineData,
    required Color sparklineColor,
    bool isPremium = false,
    bool isRating = false,
  }) {
    final theme = Theme.of(context);
    final cardBg = isPremium ? AppColors.primary : AppColors.surfaceLowest;
    final textColor = isPremium ? Colors.white : AppColors.onSurface;
    final subColor = isPremium ? Colors.white.withOpacity(0.8) : AppColors.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isPremium ? AppTheme.shadowLevel2 : AppTheme.shadowLevel1,
        border: isPremium ? null : Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              Row(
                children: [
                  if (!isRating) ...[
                    Icon(Icons.trending_up, size: 12, color: trendColor),
                    const SizedBox(width: 2),
                  ],
                  Text(
                    trendText,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: trendColor,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: subColor,
                  fontSize: 11,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isRating)
                    const Icon(Icons.star, color: Colors.amber, size: 14)
                  else if (sparklineData.isNotEmpty)
                    Expanded(
                      child: SizedBox(
                        height: 16,
                        child: CustomPaint(
                          painter: SparklinePainter(
                            data: sparklineData,
                            color: sparklineColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPendingApplications(BuildContext context, int pendingCount) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  'Pending Applications',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),
                if (pendingCount > 0) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      pendingCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            TextButton(
              onPressed: widget.onNavigateToProperties,
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 8),

        if (pendingCount == 0)
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceLowest,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppTheme.shadowLevel1,
            ),
            child: Column(
              children: [
                const Icon(Icons.check_circle_outline, color: AppColors.success, size: 40),
                const SizedBox(height: 12),
                Text(
                  'No pending applications',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          )
        else ...[
          if (!_priyaActionDone) ...[
            _buildApplicationCard(
              context,
              name: 'Priya Sharma',
              avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBRnv3XKMQjuB1W7JQ2WHlX7yjy5u_HEezY4OHJtR6wf1ayT_fB-icuR2ujeXCANA_BCICI0AuN-RngINwPAztlLvTfC8ZSgWWzFSystwl1iH9PexAzpOe5js-v4_TqjrAxVqVvkJZhOtsyVn9EEUnUI11-k5yQHEXPGGxWckGKxCSXalpQafCDGobSOAYlfu7W1y-Jh4FvnULrZunMi4xGOHZX5cF_KDKvpXfZY2ruzca8wjpu_AAM3Z5dQjMhfgTjwcWkZGPkVrzR',
              roomInfo: 'Serenity Gardens • Rm 204',
              timeInfo: '2h ago',
              isVerified: true,
              onDecline: () {
                setState(() => _priyaActionDone = true);
              },
              onApprove: () {
                setState(() => _priyaActionDone = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Priya Sharma application approved!'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
          if (!_rahulActionDone) ...[
            _buildApplicationCard(
              context,
              name: 'Rahul Verma',
              avatarUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB5OpQcCXzb6ZHAOFWht9hGy_itH35fqznVekyOQdlqQw3qWgZgO2V4LGAjm6Y5M7P_g8FskGCX3gZMLnGUdKZ6XOitZ9cxFYupgYEcomY-sWYEpfpOH55vtWRkdArqa-aoF1p067rQKzUS3x76Gd6AymPsyj_IlgOKmR-S7Wy9t7AxWnvjMBLOikU_Eobdo9UjH7e2BWO-3jGpLpcgkj7rnuma7_99Su_oeKs6us7OB4a78mmtb4yZMXqrPOMULOv-iCzFo437CWmf',
              roomInfo: 'Oasis PG • Bed 3',
              timeInfo: '5h ago',
              isVerified: false,
              onDecline: () {
                setState(() => _rahulActionDone = true);
              },
              onApprove: () {
                setState(() => _rahulActionDone = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Rahul Verma application approved!'),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildApplicationCard(
    BuildContext context, {
    required String name,
    required String avatarUrl,
    required String roomInfo,
    required String timeInfo,
    required bool isVerified,
    required VoidCallback onDecline,
    required VoidCallback onApprove,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.shadowLevel1,
        border: Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        avatarUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, _, __) => const Icon(Icons.person),
                      ),
                    ),
                  ),
                  if (isVerified)
                    Positioned(
                      bottom: -2,
                      right: -2,
                      child: Container(
                        padding: const EdgeInsets.all(1),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.verified, color: AppColors.primary, size: 14),
                      ),
                    )
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined, size: 12, color: AppColors.onSurfaceVariant),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            roomInfo,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  timeInfo,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onDecline,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.onSurfaceVariant,
                    side: const BorderSide(color: AppColors.outlineVariant),
                    minimumSize: const Size.fromHeight(36),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.close, size: 14),
                      SizedBox(width: 4),
                      Text('Decline'),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onApprove,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(36),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 1,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, size: 14),
                      SizedBox(width: 4),
                      Text('Approve'),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTransactionLog(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Transaction Log',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.onSurface,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'OCTOBER',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.4),
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppTheme.shadowLevel1,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Column(
              children: [
                _buildTransactionRow(
                  context,
                  name: 'Anjali Kumar',
                  status: 'Paid',
                  statusColor: AppColors.success,
                  details: '₹12,000 • GPay • Oct 5',
                  icon: Icons.account_balance_wallet_outlined,
                  iconBg: AppColors.successContainer,
                  iconColor: AppColors.success,
                  isPaid: _anjaliPaid,
                  onChanged: (val) {
                    setState(() {
                      _anjaliPaid = val;
                    });
                  },
                ),
                _buildTransactionRow(
                  context,
                  name: 'Deepak Patel',
                  status: 'Overdue',
                  statusColor: AppColors.error,
                  details: '₹15,500 • Due Oct 2',
                  icon: Icons.warning_amber_outlined,
                  iconBg: AppColors.errorContainer,
                  iconColor: AppColors.error,
                  isOverdue: true,
                  isPaid: _deepakPaid,
                  onChanged: (val) {
                    setState(() {
                      _deepakPaid = val;
                    });
                  },
                ),
                _buildTransactionRow(
                  context,
                  name: 'Sneha Menon',
                  status: 'Pending',
                  statusColor: AppColors.primary,
                  details: '₹8,000 • Net Banking • Oct 10',
                  icon: Icons.schedule,
                  iconBg: AppColors.secondaryContainer,
                  iconColor: AppColors.primary,
                  isPaid: _snehaPaid,
                  onChanged: (val) {
                    setState(() {
                      _snehaPaid = val;
                    });
                  },
                  isLast: true,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceLowest.withOpacity(0.5),
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3), style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: AppColors.primary, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Insight: Occupancy is up 4% this month. Consider adjusting prices for the upcoming holiday season.',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 10,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionRow(
    BuildContext context, {
    required String name,
    required String status,
    required Color statusColor,
    required String details,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required bool isPaid,
    required ValueChanged<bool> onChanged,
    bool isOverdue = false,
    bool isLast = false,
  }) {
    final theme = Theme.of(context);
    final rowBg = (isOverdue && !isPaid) ? AppColors.errorContainer.withOpacity(0.2) : Colors.transparent;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: rowBg,
        border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.surfaceContainerHigh, width: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isPaid 
                            ? AppColors.successContainer 
                            : (isOverdue ? AppColors.errorContainer : AppColors.secondaryContainer),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        isPaid ? 'PAID' : status.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isPaid 
                              ? AppColors.success 
                              : (isOverdue ? AppColors.error : AppColors.primary),
                          fontWeight: FontWeight.bold,
                          fontSize: 8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  details,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: (isOverdue && !isPaid) ? AppColors.error : AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isPaid,
            onChanged: onChanged,
            activeColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withOpacity(0.3),
            inactiveThumbColor: AppColors.outlineVariant,
            inactiveTrackColor: AppColors.surfaceContainerHigh,
          ),
        ],
      ),
    );
  }
}

class SparklinePainter extends CustomPainter {
  final List<double> data;
  final Color color;

  SparklinePainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final double stepX = size.width / (data.length - 1);
    
    path.moveTo(0, size.height - (data[0] * size.height));
    for (int i = 1; i < data.length; i++) {
      path.lineTo(i * stepX, size.height - (data[i] * size.height));
    }
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SparklinePainter oldDelegate) {
    return oldDelegate.data != data || oldDelegate.color != color;
  }
}
