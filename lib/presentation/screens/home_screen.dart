import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_dimensions.dart';
import '../providers/auth/auth_provider.dart';
import 'modules/drug_info_screen.dart';
import 'modules/software_help_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  List<Widget> get _screens => [
    const DashboardTab(),
    const SoftwareHelpScreen(), // Chat/Assistant tab
    const ExamTab(), // Keep placeholder for now
    const DrugInfoScreen(), // Drug tab
    const ProfileTab(),
  ];

  final List<BottomNavigationBarItem> _bottomNavItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.dashboard_outlined),
      activeIcon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.chat_outlined),
      activeIcon: Icon(Icons.chat),
      label: 'Chat',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.quiz_outlined),
      activeIcon: Icon(Icons.quiz),
      label: 'Exams',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.medication_outlined),
      activeIcon: Icon(Icons.medication),
      label: 'Drugs',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pharmacy Assistant Pro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Navigate to notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              // TODO: Navigate to settings
            },
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: _bottomNavItems,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.padding16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back, ${authProvider.userDisplayName}!',
                        style: AppTextStyles.headlineSmall,
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      Text(
                        'Ready to assist with your pharmacy needs?',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: AppDimensions.spacing24),

          // Quick Actions
          Text(
            'Quick Actions',
            style: AppTextStyles.titleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: AppDimensions.spacing16),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: AppDimensions.spacing12,
            mainAxisSpacing: AppDimensions.spacing12,
            childAspectRatio: 0.95,
            children: [
              _buildQuickActionCard(
                context,
                icon: Icons.chat_outlined,
                title: 'AI Assistant',
                subtitle: 'Get instant help',
                color: AppColors.primary,
                onTap: () {
                  context.push('/software-help');
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.quiz_outlined,
                title: 'Practice Exam',
                subtitle: 'Test your knowledge',
                color: AppColors.secondary,
                onTap: () {
                  // TODO: Navigate to exam
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.medication_outlined,
                title: 'Drug Lookup',
                subtitle: 'Find drug information',
                color: AppColors.accent,
                onTap: () {
                  context.push('/drug-info');
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.help_outline,
                title: 'Rejection Helper',
                subtitle: 'Resolve insurance issues',
                color: AppColors.success,
                onTap: () {
                  context.push('/rejection-helper');
                },
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing24),

          // Recent Activity
          Text(
            'Recent Activity',
            style: AppTextStyles.titleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: AppDimensions.spacing16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.padding16),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.chat_outlined),
                    title: const Text('Chat with AI Assistant'),
                    subtitle: const Text('2 minutes ago'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // TODO: Navigate to chat
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.quiz_outlined),
                    title: const Text('Completed Practice Exam'),
                    subtitle: const Text('1 hour ago'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // TODO: Navigate to exam results
                    },
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.medication_outlined),
                    title: const Text('Looked up Aspirin'),
                    subtitle: const Text('3 hours ago'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // TODO: Navigate to drug info
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.padding12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: AppDimensions.spacing8),
              Text(
                title,
                style: AppTextStyles.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppDimensions.spacing4),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatTab extends StatelessWidget {
  const ChatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Chat Tab - Coming Soon'));
  }
}

class ExamTab extends StatelessWidget {
  const ExamTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Exam Tab - Coming Soon'));
  }
}

class DrugTab extends StatelessWidget {
  const DrugTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Drug Tab - Coming Soon'));
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.padding16),
      child: Column(
        children: [
          // Profile Header
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.padding16),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          authProvider.userInitials,
                          style: AppTextStyles.headlineMedium.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing16),
                      Text(
                        authProvider.userDisplayName,
                        style: AppTextStyles.headlineSmall,
                      ),
                      const SizedBox(height: AppDimensions.spacing4),
                      Text(
                        authProvider.userEmail ?? '',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacing8),
                      Chip(
                        label: Text(
                          authProvider.userRole ?? 'User',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        backgroundColor: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: AppDimensions.spacing24),

          // Profile Options
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Edit Profile'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Navigate to edit profile
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Navigate to settings
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Help & Support'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Navigate to help
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Navigate to about
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.spacing24),

          // Logout Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final authProvider = context.read<AuthProvider>();
                await authProvider.logout();
                if (context.mounted) {
                  context.go('/login');
                }
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
