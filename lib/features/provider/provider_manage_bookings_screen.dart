import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class ProviderManageBookingsScreen extends StatelessWidget {
  const ProviderManageBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppHeader(title: 'Live Requests', backAction: ()=> context.go('/provider-dashboard')), // No back action for dashboard
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: 1, // Mock 1 for now
        itemBuilder: (context, index) {
          return _buildRequestCard(context);
        },
      ),
    );
  }

  Widget _buildRequestCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('NEW REQUEST',
                    style: TextStyle(color: AppColors.primary, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
              const Row(
                children: [
                  Text('● ', style: TextStyle(color: AppColors.success, fontSize: 10)),
                  Text('Live Dispatch',
                      style: TextStyle(color: AppColors.success, fontSize: 8, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage('https://placehold.co/100x100/7C3AED/ffffff?text=EW'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Emma Watson', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    Text('821 West End Dr • 2.4 miles',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 9)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Column(
              children: [
                _RequestInfoRow(label: 'Service:', value: 'Sofa Deep Chemical Wash'),
                SizedBox(height: 4),
                _RequestInfoRow(label: 'Time:', value: 'May 25 • 02:00 PM'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Job successfully accepted! Client notified.')),
                    );
                  },
                  child: const Text('Accept & Schedule', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 12),
              TextButton(
                onPressed: () {},
                child: const Text('Decline',
                    style: TextStyle(color: AppColors.darkTextSecondary, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RequestInfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _RequestInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.darkTextSecondary)),
        Text(value, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
