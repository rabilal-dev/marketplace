import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/common_widgets.dart';

class ProviderAddServiceScreen extends StatelessWidget {
  const ProviderAddServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppHeader(
        title: 'List New Service',
        backAction: () => context.go('/provider-manage-services'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add an offer to attract catalog customers.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            // Image Upload Zone
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  style: BorderStyle.none,
                ),
              ),
              child: Column(
                children: [
                  const Text('📸', style: TextStyle(fontSize: 32)),
                  const SizedBox(height: 12),
                  const Text(
                    'Upload Package Photo',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Formats: JPEG, PNG up to 10MB.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(fontSize: 9),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const AppTextField(
              label: 'Service Title',
              hint: 'e.g. Bathroom Disinfection',
            ),
            const SizedBox(height: 20),
            const AppTextField(
              label: 'Hourly/Package Pricing (\$)',
              hint: '49.00',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Text(
              'DETAILED DESCRIPTION',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Outline dynamic package requirements...',
              ),
            ),
            const SizedBox(height: 40),
            AppButton(
              label: 'Save & Publish Offer',
              onPressed: () => context.go('/provider-manage-services'),
            ),
          ],
        ),
      ),
    );
  }
}
