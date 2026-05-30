import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/common_widgets.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => context.go('/login'),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Theme.of(context).dividerColor),
                      ),
                      child: const Icon(Icons.chevron_left, size: 24),
                    ),
                  ),
                  const Text(
                    'Join ProtoServe',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.darkTextSecondary),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                'Create Account 🚀',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Get top-rated providers instantly.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 32),
              const AppTextField(
                label: 'Full Name',
                hint: 'Emma Watson',
              ),
              const SizedBox(height: 20),
              const AppTextField(
                label: 'Email Address',
                hint: 'emma.watson@gmail.com',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              const AppTextField(
                label: 'Mobile Number',
                hint: '+1 (555) 234-5678',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              const AppTextField(
                label: 'Password',
                hint: 'Min. 8 characters',
                isPassword: true,
              ),
              const Spacer(),
              AppButton(
                label: 'Create Free Account',
                onPressed: () => context.go('/home'),
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: () => context.go('/login'),
                  child: RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.bodySmall,
                      children: const [
                        TextSpan(text: "Already have an account? "),
                        TextSpan(
                          text: 'Log In',
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
