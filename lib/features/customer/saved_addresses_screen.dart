import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/mock/mock_data.dart';
import '../../core/widgets/common_widgets.dart';
import '../../models/models.dart';

class SavedAddressesScreen extends StatefulWidget {
  const SavedAddressesScreen({super.key});

  @override
  State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
  bool _isAddingAddress = false;
  String _selectedEmoji = '🏠';

  final TextEditingController _labelController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _aptController = TextEditingController();
  final TextEditingController _zipController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  bool _isDefault = true;

  @override
  Widget build(BuildContext context) {
    final mockData = Provider.of<MockData>(context);

    return Scaffold(
      appBar: AppHeader(
        title: _isAddingAddress ? 'Add New Address' : 'Saved Addresses',
        backAction: () => context.go('/profile'),
      ),
      body: _isAddingAddress ? _buildAddAddressForm(context, mockData) : _buildAddressList(context, mockData),
    );
  }

  Widget _buildAddressList(BuildContext context, MockData mockData) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: mockData.addresses.length,
            itemBuilder: (context, index) {
              final address = mockData.addresses[index];
              return _buildAddressCard(context, address, mockData);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: AppButton(
            label: '+ Add New Address',
            onPressed: () => setState(() => _isAddingAddress = true),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressCard(BuildContext context, Address address, MockData mockData) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: address.isDefault ? AppColors.primary : Theme.of(context).dividerColor,
          width: address.isDefault ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    address.label.split(' ').last,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(address.label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        if (address.isDefault)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'PRIMARY',
                              style: TextStyle(color: AppColors.primary, fontSize: 8, fontWeight: FontWeight.bold),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${address.street}, ${address.apartment}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
                    ),
                    Text(
                      '${address.city}, ${address.state} ${address.zip}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 9),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (!address.isDefault)
                GestureDetector(
                  onTap: () => mockData.setDefaultAddress(address.id),
                  child: const Text(
                    'Set as default',
                    style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                )
              else
                const Row(
                  children: [
                    Icon(Icons.check, color: AppColors.success, size: 12),
                    SizedBox(width: 4),
                    Text(
                      'Primary location',
                      style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              GestureDetector(
                onTap: () => mockData.deleteAddress(address.id),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.redAccent, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddAddressForm(BuildContext context, MockData mockData) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ADDRESS TYPE / LABEL',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _emojiTile('Home 🏠', '🏠'),
              _emojiTile('Office 💼', '💼'),
              _emojiTile('Gym 🏋️', '🏋️'),
              _emojiTile('Other 📍', '📍'),
            ],
          ),
          const SizedBox(height: 24),
          AppTextField(label: 'Custom Label Name', hint: 'e.g. My Flat, Partner Suite', controller: _labelController),
          const SizedBox(height: 20),
          AppTextField(label: 'Street Address', hint: 'e.g. 104 West End Dr', controller: _streetController),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: AppTextField(label: 'Apartment/Suite', hint: 'e.g. Apt 4B', controller: _aptController)),
              const SizedBox(width: 16),
              Expanded(child: AppTextField(label: 'ZIP Code', hint: 'e.g. 10025', controller: _zipController)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: AppTextField(label: 'City', hint: 'e.g. New York', controller: _cityController)),
              const SizedBox(width: 16),
              Expanded(child: AppTextField(label: 'State', hint: 'e.g. NY', controller: _stateController)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Checkbox(
                value: _isDefault,
                onChanged: (value) => setState(() => _isDefault = value ?? false),
                activeColor: AppColors.primary,
              ),
              const Text('Set as default active address', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
            ],
          ),
          const SizedBox(height: 32),
          AppButton(
            label: 'Save Address',
            onPressed: () {
              if (_streetController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a street address.')));
                return;
              }
              final newAddress = Address(
                id: DateTime.now().toString(),
                label: '${_labelController.text.isEmpty ? "Address" : _labelController.text} $_selectedEmoji',
                street: _streetController.text,
                apartment: _aptController.text,
                city: _cityController.text,
                state: _stateController.text,
                zip: _zipController.text,
                isDefault: _isDefault,
              );
              mockData.addAddress(newAddress);
              setState(() => _isAddingAddress = false);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Address saved successfully!')));
            },
          ),
        ],
      ),
    );
  }

  Widget _emojiTile(String label, String emoji) {
    final isSelected = _selectedEmoji == emoji;
    return GestureDetector(
      onTap: () => setState(() => _selectedEmoji = emoji),
      child: Container(
        width: 75,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : Theme.of(context).dividerColor),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 4),
            Text(label.split(' ')[0], style: TextStyle(fontSize: 9, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }
}
