import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'list_your_property_screen.dart';

class PropertyManagementScreen extends StatefulWidget {
  const PropertyManagementScreen({super.key});

  @override
  State<PropertyManagementScreen> createState() => _PropertyManagementScreenState();
}

class _PropertyManagementScreenState extends State<PropertyManagementScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock data for applications
  final List<Map<String, dynamic>> _applications = [
    {
      'id': 1,
      'name': 'Alex Rivera',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCBC1KUZ-l0VVg2JBxlF70GgwT10KvAL0gLTZ9l8A0sSszGSc7YYv0SdCjeS6LJY8pD8D0zvX0ct5p3Y-d_0p4olkx4TcBlBM6xtUNfN6IG5GLnCiQYKJvDaq2IVqhC0qWqnQlAR_oLOP-UC5tDD5uD6GTQI8pMtqbX-g0YlcUMOhYL5HN_0sdqQctE0mO8ewbZUbQjfCTh2nYAhN44mxggCNQckmxjNUppul7VkAioASSRMkD44lXxkjqtB53x6Q0VcxibHA29SRbO',
      'sharingType': 'Single Room',
      'org': 'University of Design',
      'icon': Icons.school,
      'requestedRoom': 'Premium Studio — Sector 42',
    },
    {
      'id': 2,
      'name': 'Sarah Chen',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDwVrro4WKL_8FEs37YmyJ3x24zwwzXBjnUSI5RTKgLRkI6mWo6DXTxmFwzP7uha-DdjCOkDyCydPbkN2naN7gDLexombG_ZGXmwbwyP4DgqBUuhEOSzxk5FtVVtFGb-A8R4AT_o_Hh_tV6mAWmOJhYVqKiKoB1rN622KfkxrsXXxOjwR1xfUW_9a5AeNGpS3k1He5LX97ySBuVHUcJ9r5XXWsT4GJtXazjmPulNO1bKLe7iIzFf-Osu6EXplu6ysazNmE2DwTOUJ-F',
      'sharingType': 'Double Sharing',
      'org': 'Junior Architect at Flux',
      'icon': Icons.work_outline,
      'requestedRoom': 'Skyview Apartments — Room 402',
    },
    {
      'id': 3,
      'name': 'Marcus Thorne',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCUzJs8aLr7oKfaDfOAsBtbvAjwm9IvJP-Y0NU8AfVR4yNH_sR9ChhbGSXnnG2F-XEqVnfuKSjEvEsEvfdMlTMtt6BJdsHL19Xm7xrMGrsc6_zsOLuJf1QGUxQ0775QBRiLNziqmvN1nA6tb_x0N7vzH7pLZYIAktr8-U7yt9Pr9-pp85NC9f06dnjztOMPj9OxwvcHNp8Md8jccMi3MujrL3qzGyY4dHlE65_XHBgCq3n70rGbBtCiLFO7FEKCte89pDa8-54-oybB',
      'sharingType': 'Triple Sharing',
      'org': 'Tech Institute',
      'icon': Icons.school,
      'requestedRoom': 'Grand Hostel — Wing B',
    },
  ];

  // Mock data for tenants
  final List<Map<String, dynamic>> _tenants = [
    {
      'name': 'Elena Rodriguez',
      'email': 'elena.r@example.com',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDWFjs6p23iSdl72dfyLHOqibAvloSxHG7KwRGKrKzzalyqiHE5z6hVdeng72BuIxweMwo4SnSMfxBTxRKd1-dLZBfYryRmOs2LHPXl2qjxAnPrPYC-JeFwRnRu4bV4eKM_nzqH4m9HIDykldGh-XW9dAO4mjsCTkJdlpC7s3lwxEoRSNS6GU-cMpS3edSs2HGgN44ZRyJHxbTbEsmJjiyjrzbMIg1wKj7F0coMXDTi1zVUI0_Mvb6QisR-3s3fE867BLfpsfW1jU2n',
      'room': 'Room 204',
      'type': 'Premium Single Studio',
      'isPaid': true,
    },
    {
      'name': 'James Wilson',
      'email': 'j.wilson@example.com',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBCh73qmDpy8XJ7aKUloApihLpsCHlcCf4_WIqo_7tSnxo9OHDmRKhywXoMyz8EjvFXTbMhHOsFojCnLVqdmlwfyiEqXh_QljysVmvlk3Wp5WPhXPlTGdawBGPCgwlifPba0YrA2ruNAs1Uu8BA5bTDjWj8EhzUwaeO3EGJ-AusL9ZgCkFYxVK0KKtvJTI9pKfGPcPwki7J3R1IXKDQ8-BRHQbGaUdPC2GKuxTmhn7yu5PD5GzVM4aGFL_Omf-XkBcXQAJ5OJWk5wKe',
      'room': 'Room 108',
      'type': 'Standard Double Sharing',
      'isPaid': false,
    },
    {
      'name': 'Mia Ishiguro',
      'email': 'm.ishi@example.com',
      'avatarUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDdNZSZQM80kQ38KWlgNAz1zSpazRTQ7w3ycu9rQ676eve6ofvSNRAMqO59xmedihPcR3eGpdrAnImN5qbJ9O005itAI34TW2nCAy5vxwJJy4gu69x4gsk7fuV0h2ly11o37pN-eqLA9xJX4yFq2Q3CRSpiGpq5KRoOop5okFireko0CvOcseaGavy42BsjBQIDzr5Q65wIDOlpq4FFenMzOKgxcevVIZgnEGI5fo7E6I9L4_4noSWMa3_mtgpRYSY5exMAYM_MwL6a',
      'room': 'Room 312',
      'type': 'Executive Suite',
      'isPaid': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _approveApplication(int id, String name) {
    setState(() {
      final appIndex = _applications.indexWhere((app) => app['id'] == id);
      if (appIndex != -1) {
        final app = _applications[appIndex];
        // Move to tenants mock list
        _tenants.add({
          'name': app['name'],
          'email': '${app['name'].toLowerCase().replaceAll(' ', '.')}@example.com',
          'avatarUrl': app['avatarUrl'],
          'room': 'TBD',
          'type': app['sharingType'],
          'isPaid': false,
        });
        _applications.removeAt(appIndex);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name approved and added to active tenants list!'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _declineApplication(int id, String name) {
    setState(() {
      _applications.removeWhere((app) => app['id'] == id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name application declined.'),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 800;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surfaceLowest,
        elevation: 0.5,
        scrolledUnderElevation: 1,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.onSurfaceVariant),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.home_work, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 8),
            Text(
              'Stay Find',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.primary,
                letterSpacing: -0.5,
              ),
            ),
          ],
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
          const SizedBox(width: 12),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tab Navigation shortcuts
              _buildShortcutTabs(context),
              const SizedBox(height: 24),

              // TabBar for Applications / Tenants
              Container(
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppColors.outlineVariant, width: 0.5)),
                ),
                child: TabBar(
                  controller: _tabController,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.onSurfaceVariant,
                  indicatorColor: AppColors.primaryContainer,
                  indicatorWeight: 3,
                  labelStyle: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                  tabs: const [
                    Tab(text: 'Pending Applications'),
                    Tab(text: 'Current Tenants'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Tab content
              SizedBox(
                height: 500, // Fixed height constraint for tab contents
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPendingApplicationsView(context, isDesktop),
                    _buildCurrentTenantsView(context, isDesktop),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShortcutTabs(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildShortcutItem(
            context,
            icon: Icons.add_home,
            label: 'Add Listing',
            isActive: true,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ListYourPropertyScreen()),
              );
            },
          ),
          _buildShortcutItem(
            context,
            icon: Icons.analytics_outlined,
            label: 'Reports',
            onTap: () {},
          ),
          _buildShortcutItem(
            context,
            icon: Icons.chat_bubble_outline,
            label: 'Messages',
            onTap: () {},
          ),
          _buildShortcutItem(
            context,
            icon: Icons.support_agent,
            label: 'Support',
            onTap: () {},
          ),
          _buildShortcutItem(
            context,
            icon: Icons.settings_outlined,
            label: 'Settings',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildShortcutItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    bool isActive = false,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final bgColor = isActive ? AppColors.primaryContainer : AppColors.surfaceContainer;
    final fgColor = isActive ? AppColors.onPrimary : AppColors.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: fgColor, size: 20),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingApplicationsView(BuildContext context, bool isDesktop) {
    if (_applications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 60, color: AppColors.success),
            const SizedBox(height: 16),
            Text(
              'All applications processed!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: _applications.length,
      itemBuilder: (context, index) {
        final app = _applications[index];
        return _buildApplicationDetailCard(context, app, isDesktop);
      },
    );
  }

  Widget _buildApplicationDetailCard(BuildContext context, Map<String, dynamic> app, bool isDesktop) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppTheme.shadowLevel1,
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    app['avatarUrl'],
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => const Icon(Icons.person, size: 32),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            app['name'],
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            app['sharingType'],
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.onSecondaryContainer,
                              fontWeight: FontWeight.bold,
                              fontSize: 8,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(app['icon'] as IconData, size: 16, color: AppColors.onSurfaceVariant.withOpacity(0.6)),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            app['org'],
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.onSurfaceVariant.withOpacity(0.8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'REQUESTED ROOM',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.onSurfaceVariant.withOpacity(0.6),
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                    fontSize: 8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  app['requestedRoom'],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _approveApplication(app['id'], app['name']),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(40),
                    elevation: 1,
                  ),
                  child: const Text('Approve'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _declineApplication(app['id'], app['name']),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.outlineVariant, width: 2),
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(40),
                  ),
                  child: const Text('Decline'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentTenantsView(BuildContext context, bool isDesktop) {
    if (_tenants.isEmpty) {
      return Center(
        child: Text(
          'No active tenants found.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.outline),
        ),
      );
    }

    return ListView.builder(
      itemCount: _tenants.length,
      itemBuilder: (context, index) {
        final tenant = _tenants[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceLowest,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppTheme.shadowLevel1,
            border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceContainer,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.network(
                    tenant['avatarUrl'],
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => const Icon(Icons.person, size: 24),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tenant['name'],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tenant['email'],
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.meeting_room, size: 14, color: AppColors.primary),
                      const SizedBox(width: 2),
                      Text(
                        tenant['room'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: tenant['isPaid'] ? Colors.green[50] : Colors.orange[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: tenant['isPaid'] ? Colors.green[200]! : Colors.orange[200]!),
                    ),
                    child: Text(
                      tenant['isPaid'] ? 'Paid' : 'Pending',
                      style: TextStyle(
                        color: tenant['isPaid'] ? Colors.green[800] : Colors.orange[800],
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.more_vert, color: AppColors.primary),
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Drawer Header
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            currentAccountPicture: Container(
              decoration: const BoxDecoration(shape: BoxShape.circle),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAEJuuL_COYSirKIGECMeLN5p6MUj7C66a8-BGdTXyfbCPkbfhrCEDbVda_f3slHsQMw8DdB94Rn_esYA0jVmAZjw8RMVsq_yoLpaTDHnuoutJXAsTa8FscM09ZjoySor2FaKBChnk6ZdQc5YOhVB8xHVLfZTcXqgFZhJFpE-G6u3fdqw5KBgC5RnI4NoTfJ5G2RY1petdW2RbytvA5LJJPoCeyqhhqMn2f9BV1r5aTiONu5dQ7Mr242KjfN0HqcnYTkz9xhhPMTJ4i',
                  fit: BoxFit.cover,
                  errorBuilder: (context, _, __) => const Icon(Icons.person, color: Colors.white),
                ),
              ),
            ),
            accountName: const Text('StayFind Admin', style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Grand Heritage Hostel', style: TextStyle(fontSize: 12)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryContainer.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Premium Partner',
                    style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.dashboard, color: AppColors.primary),
            title: const Text('Overview'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.home_work, color: AppColors.primary),
            title: const Text('Property Profile'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.bed, color: AppColors.primary),
            title: const Text('Room Settings'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.engineering, color: AppColors.primary),
            title: const Text('Staff Management'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.help, color: AppColors.primary),
            title: const Text('Help Center'),
            onTap: () => Navigator.pop(context),
          ),
          const Spacer(),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: AppColors.error),
            title: const Text('Logout', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
            onTap: () {
              Navigator.pop(context); // close drawer
              // trigger logout logic or route to onboarding
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
