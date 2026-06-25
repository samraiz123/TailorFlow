import 'package:flutter/material.dart';

enum UserRole { admin, manager, tailor, receptionist, cashier }

enum OrderStatus {
  pending,
  measuring,
  cutting,
  stitching,
  embroidery,
  ironing,
  qualityCheck,
  ready,
  delivered,
  cancelled,
}

enum PaymentStatus { paid, partiallyPaid, unpaid }

extension UserRoleLabel on UserRole {
  String get label => switch (this) {
    UserRole.admin => 'Admin',
    UserRole.manager => 'Manager',
    UserRole.tailor => 'Tailor',
    UserRole.receptionist => 'Receptionist',
    UserRole.cashier => 'Cashier',
  };
}

extension OrderStatusLabel on OrderStatus {
  String get label => switch (this) {
    OrderStatus.pending => 'Pending',
    OrderStatus.measuring => 'Measuring',
    OrderStatus.cutting => 'Cutting',
    OrderStatus.stitching => 'Stitching',
    OrderStatus.embroidery => 'Embroidery',
    OrderStatus.ironing => 'Ironing',
    OrderStatus.qualityCheck => 'Quality Check',
    OrderStatus.ready => 'Ready',
    OrderStatus.delivered => 'Delivered',
    OrderStatus.cancelled => 'Cancelled',
  };
}

extension PaymentStatusLabel on PaymentStatus {
  String get label => switch (this) {
    PaymentStatus.paid => 'Paid',
    PaymentStatus.partiallyPaid => 'Partially Paid',
    PaymentStatus.unpaid => 'Unpaid',
  };

  Color get color => switch (this) {
    PaymentStatus.paid => const Color(0xFF16A34A),
    PaymentStatus.partiallyPaid => const Color(0xFFEAB308),
    PaymentStatus.unpaid => const Color(0xFFDC2626),
  };
}

class Customer {
  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.notes,
    required this.preferences,
  });

  final String id;
  final String name;
  final String phone;
  final String address;
  final String notes;
  final String preferences;
}

class MeasurementProfile {
  const MeasurementProfile({
    required this.id,
    required this.customerId,
    required this.category,
    required this.dressType,
    required this.updatedAt,
    required this.values,
    required this.referenceImages,
  });

  final String id;
  final String customerId;
  final String category;
  final String dressType;
  final DateTime updatedAt;
  final Map<String, double> values;
  final List<String> referenceImages;
}

class StaffMember {
  const StaffMember({
    required this.id,
    required this.name,
    required this.role,
    required this.activeOrders,
    required this.completedOrders,
    required this.rating,
  });

  final String id;
  final String name;
  final UserRole role;
  final int activeOrders;
  final int completedOrders;
  final double rating;
}

class TailorOrder {
  const TailorOrder({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.dressType,
    required this.tailorName,
    required this.status,
    required this.paymentStatus,
    required this.dueDate,
    required this.amount,
    required this.paid,
    required this.notes,
    required this.history,
  });

  final String id;
  final String customerId;
  final String customerName;
  final String dressType;
  final String tailorName;
  final OrderStatus status;
  final PaymentStatus paymentStatus;
  final DateTime dueDate;
  final double amount;
  final double paid;
  final String notes;
  final List<String> history;

  double get balance => amount - paid;
}

class NotificationItem {
  const NotificationItem({
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
  });

  final String title;
  final String body;
  final String time;
  final IconData icon;
}
