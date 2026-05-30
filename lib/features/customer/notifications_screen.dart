import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/mock/mock_data.dart';
import '../../core/widgets/common_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mockData = Provider.of<MockData>(context);

    return Scaffold(
      appBar: AppHeader(title: 'Notifications', backAction: ()=> context.push('/home')),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: mockData.notifications.length,
        itemBuilder: (context, index) {
          final notification = mockData.notifications[index];
          return _buildNotificationCard(context, notification);
        },
      ),
    );
  }

  Widget _buildNotificationCard(BuildContext context, dynamic notification) {
    Color typeColor = AppColors.primary;
    String icon = '🎉';

    if (notification.type == 'payment') {
      typeColor = AppColors.success;
      icon = '💰';
    } else if (notification.type == 'promo') {
      typeColor = AppColors.warning;
      icon = '🏷️';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: typeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Text(icon, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  notification.message,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10, height: 1.4),
                ),
                const SizedBox(height: 8),
                Text(
                  '${DateFormat('mm').format(DateTime.now().difference(notification.timestamp).inMinutes > 60 ? DateTime.now() : DateTime.fromMillisecondsSinceEpoch(DateTime.now().difference(notification.timestamp).inMilliseconds))} mins ago',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
