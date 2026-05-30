import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/mock/mock_data.dart';
import '../../core/widgets/common_widgets.dart';

class ProviderSelectScreen extends StatefulWidget {
  final String serviceId;
  const ProviderSelectScreen({super.key, required this.serviceId});

  @override
  State<ProviderSelectScreen> createState() => _ProviderSelectScreenState();
}

class _ProviderSelectScreenState extends State<ProviderSelectScreen> {
  String? _selectedProviderId;

  @override
  Widget build(BuildContext context) {
    final mockData = Provider.of<MockData>(context);

    return Scaffold(
      appBar: AppHeader(
        title: 'Choose Provider',
        backAction: () => context.push('/service-detail/${widget.serviceId}'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: mockData.providers.length,
              itemBuilder: (context, index) {
                final provider = mockData.providers[index];
                return _buildProviderCard(context, provider);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: AppButton(
              label: 'Continue with Selected Provider',
              onPressed: () {
                if (_selectedProviderId != null) {
                  context.go('/booking-flow');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please select a provider first.'),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderCard(BuildContext context, dynamic provider) {
    final isSelected = _selectedProviderId == provider.id;

    return GestureDetector(
      onTap: () => setState(() => _selectedProviderId = provider.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : Theme.of(context).dividerColor,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: Text(
                        provider.avatar,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          provider.name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            provider.tag.toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${provider.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'fixed rate',
                      style: TextStyle(
                        color: AppColors.darkTextSecondary,
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoCol(
                  context,
                  '★ ${provider.rating}',
                  '${provider.taskCount}+ tasks',
                  AppColors.success,
                ),
                _buildInfoCol(
                  context,
                  '${provider.distance} mi',
                  'Distance',
                  AppColors.primary,
                ),
                _buildInfoCol(
                  context,
                  provider.isOnline ? 'Today' : 'Tomorrow',
                  'Earliest slot',
                  AppColors.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCol(
    BuildContext context,
    String title,
    String subtitle,
    Color titleColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: titleColor,
          ),
        ),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 8),
        ),
      ],
    );
  }
}
