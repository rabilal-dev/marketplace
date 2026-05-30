import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/mock/mock_data.dart';
import '../../core/widgets/common_widgets.dart';
import '../../core/widgets/app_bottom_nav.dart';

class ProviderProfileScreen extends StatelessWidget {
  const ProviderProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockData = Provider.of<MockData>(context);
    final provider = mockData.providers[0];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(32),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                border: Border(bottom: BorderSide(color: Theme.of(context).dividerColor)),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        child: Text(
                          provider.avatar,
                          style: const TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check, color: Colors.white, size: 10),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(provider.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    'VETTED SUPER PARTNER',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Row(
                    children: [
                      Expanded(child: _buildBadge(context, 'COMPLETED', '${provider.taskCount}+', AppColors.primary)),
                      const SizedBox(width: 8),
                      Expanded(child: _buildBadge(context, 'SCORE', '★ ${provider.rating}', AppColors.success)),
                      const SizedBox(width: 8),
                      Expanded(child: _buildBadge(context, 'AVG REPLY', '15m', AppColors.warning)),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'WORK PORTFOLIO',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.5,
                    children: [
                      _buildPortfolioItem(context, 'Living Room Scrub'),
                      _buildPortfolioItem(context, 'Chemical Vacuum'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  AppButton(
                    label: 'Sign Out Account',
                    isPrimary: false,
                    onPressed: () => context.go('/login'),
                  ),
                  const SizedBox(height: 12),
                  // Demo Switcher
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _roleButton(context, 'Customer', '/home', AppColors.primary),
                        const SizedBox(width: 12),
                        _roleButton(context, 'Provider', '/provider-dashboard', AppColors.success),
                        const SizedBox(width: 12),
                        _roleButton(context, 'Admin', '/admin-dashboard', AppColors.warning),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 2, role: UserRole.provider),
    );
  }

  Widget _roleButton(BuildContext context, String label, String path, Color color) {
    return InkWell(
      onTap: () => context.go(path),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppColors.darkTextSecondary)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildPortfolioItem(BuildContext context, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Center(
        child: Text(label, style: const TextStyle(fontSize: 10, color: AppColors.darkTextSecondary)),
      ),
    );
  }
}
