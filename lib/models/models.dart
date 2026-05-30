class Category {
  final String id;
  final String name;
  final String icon;
  final int serviceCount;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.serviceCount,
  });
}

class Service {
  final String id;
  final String categoryId;
  final String title;
  final String description;
  final double price;
  final String icon;
  final double rating;
  final int reviewCount;
  final bool isPopular;

  Service({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
    required this.rating,
    required this.reviewCount,
    this.isPopular = false,
  });
}

class ProviderModel {
  final String id;
  final String name;
  final String avatar;
  final String tag;
  final double rating;
  final int taskCount;
  final double distance;
  final double price;
  final bool isOnline;

  ProviderModel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.tag,
    required this.rating,
    required this.taskCount,
    required this.distance,
    required this.price,
    this.isOnline = false,
  });
}

class Address {
  final String id;
  final String label;
  final String street;
  final String apartment;
  final String city;
  final String state;
  final String zip;
  bool isDefault;

  Address({
    required this.id,
    required this.label,
    required this.street,
    required this.apartment,
    required this.city,
    required this.state,
    required this.zip,
    this.isDefault = false,
  });
}

class Booking {
  final String id;
  final String serviceId;
  final String providerId;
  final DateTime dateTime;
  final String status; // 'scheduled', 'completed', 'cancelled'
  final double totalPrice;

  Booking({
    required this.id,
    required this.serviceId,
    required this.providerId,
    required this.dateTime,
    required this.status,
    required this.totalPrice,
  });
}

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final String type; // 'booking', 'payment', 'promo'

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.type,
  });
}

class ChatMessage {
  final String id;
  final String sender; // 'customer', 'provider'
  final String text;
  final DateTime timestamp;

  ChatMessage({
    required this.id,
    required this.sender,
    required this.text,
    required this.timestamp,
  });
}

class User {
  final String id;
  final String name;
  final String email;
  final String avatar;
  final String membership;
  final double balance;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatar,
    required this.membership,
    required this.balance,
  });
}
