import 'package:flutter/material.dart';
import '../../models/models.dart';

class MockData extends ChangeNotifier {
  final User currentUser = User(
    id: 'u1',
    name: 'Emma Watson',
    email: 'emma.watson@gmail.com',
    avatar: 'https://placehold.co/150x150/7C3AED/ffffff?text=EW',
    membership: 'Premium Elite Member',
    balance: 125.0,
  );

  final List<Category> categories = [
    Category(id: 'c1', name: 'Home Cleaning', icon: '🧹', serviceCount: 24),
    Category(id: 'c2', name: 'Spa & Salon', icon: '💆‍♀️', serviceCount: 15),
    Category(id: 'c3', name: 'Appliances', icon: '⚡', serviceCount: 10),
    Category(id: 'c4', name: 'Plumbing', icon: '🚿', serviceCount: 12),
    Category(id: 'c5', name: 'Carpenter', icon: '🛠️', serviceCount: 8),
    Category(id: 'c6', name: 'Painting', icon: '🎨', serviceCount: 14),
  ];

  final List<Service> services = [
    Service(
      id: 's1',
      categoryId: 'c1',
      title: 'Sofa Deep Chemical Wash',
      description: 'Expert deep cleaning for your sofa using eco-friendly chemicals.',
      price: 49.0,
      icon: '🛋️',
      rating: 4.9,
      reviewCount: 1200,
      isPopular: true,
    ),
    Service(
      id: 's2',
      categoryId: 'c3',
      title: 'Smart AC Installation',
      description: 'Complete internal & piping setup for smart AC units.',
      price: 29.0,
      icon: '⚡',
      rating: 4.7,
      reviewCount: 850,
      isPopular: true,
    ),
    Service(
      id: 's3',
      categoryId: 'c1',
      title: 'Full Home Deep Clean',
      description: 'Total room, kitchen & toilet polish and sanitization.',
      price: 120.0,
      icon: '🚿',
      rating: 4.9,
      reviewCount: 3200,
    ),
  ];

  final List<ProviderModel> providers = [
    ProviderModel(
      id: 'p1',
      name: 'John Hanson Pro',
      avatar: 'JH',
      tag: 'Super Partner',
      rating: 4.9,
      taskCount: 450,
      distance: 2.4,
      price: 49.0,
      isOnline: true,
    ),
    ProviderModel(
      id: 'p2',
      name: 'Sophia Rodriguez',
      avatar: 'SR',
      tag: 'Top Rated',
      rating: 4.8,
      taskCount: 320,
      distance: 1.1,
      price: 45.0,
    ),
    ProviderModel(
      id: 'p3',
      name: 'Marcus Vance',
      avatar: 'MV',
      tag: 'Elite Expert',
      rating: 5.0,
      taskCount: 180,
      distance: 0.8,
      price: 58.0,
      isOnline: true,
    ),
  ];

  final List<Address> addresses = [
    Address(
      id: 'a1',
      label: 'Home 🏠',
      street: '821 West End Dr',
      apartment: 'Apt 4B',
      city: 'New York',
      state: 'NY',
      zip: '10025',
      isDefault: true,
    ),
    Address(
      id: 'a2',
      label: 'Office 💼',
      street: '350 5th Ave',
      apartment: 'Floor 42',
      city: 'New York',
      state: 'NY',
      zip: '10118',
    ),
  ];

  final List<Booking> bookings = [
    Booking(
      id: 'b1',
      serviceId: 's1',
      providerId: 'p1',
      dateTime: DateTime(2026, 5, 25, 14, 0),
      status: 'scheduled',
      totalPrice: 54.0,
    ),
  ];

  final List<NotificationModel> notifications = [
    NotificationModel(
      id: 'n1',
      title: 'Booking Scheduled!',
      message: 'Sofa Cleaning confirmed for May 25th at 02:00 PM with John Hanson Pro.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 2)),
      type: 'booking',
    ),
    NotificationModel(
      id: 'n2',
      title: 'Payment Receipt Generated',
      message: 'Payment checkout of \$54.00 completed successfully.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
      type: 'payment',
    ),
    NotificationModel(
      id: 'n3',
      title: 'Coupon Code Approved',
      message: 'Get 30% Off our massage services using SUMMERLIFE coupon code.',
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      type: 'promo',
    ),
  ];

  final List<ChatMessage> chatMessages = [
    ChatMessage(
      id: 'm1',
      sender: 'provider',
      text: 'Hello Emma! I will arrive at your address in 20 minutes.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    ChatMessage(
      id: 'm2',
      sender: 'customer',
      text: 'Sounds perfect, thank you so much! Please bring eco-friendly cleaning supplies.',
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    ChatMessage(
      id: 'm3',
      sender: 'provider',
      text: 'Absolutely, we only use organic certified non-toxic detergents. See you soon!',
      timestamp: DateTime.now().subtract(const Duration(minutes: 7)),
    ),
  ];

  // Helper methods to modify state
  void addAddress(Address address) {
    if (address.isDefault) {
      for (var a in addresses) {
        a.isDefault = false;
      }
    }
    addresses.add(address);
    notifyListeners();
  }

  void deleteAddress(String id) {
    addresses.removeWhere((a) => a.id == id);
    if (addresses.isNotEmpty && !addresses.any((a) => a.isDefault)) {
      addresses[0].isDefault = true;
    }
    notifyListeners();
  }

  void setDefaultAddress(String id) {
    for (var a in addresses) {
      a.isDefault = (a.id == id);
    }
    notifyListeners();
  }

  void addMessage(ChatMessage message) {
    chatMessages.add(message);
    notifyListeners();
  }
}
