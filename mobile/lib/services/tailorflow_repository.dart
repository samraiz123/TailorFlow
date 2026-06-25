import 'package:flutter/material.dart';

import '../models/tailorflow_models.dart';

class TailorFlowRepository {
  const TailorFlowRepository();

  List<Customer> get customers => const [
    Customer(
      id: 'C-1001',
      name: 'Ayesha Malik',
      phone: '+92 300 145 8890',
      address: 'Gulberg III, Lahore',
      notes: 'Prefers slim sleeves and premium buttons.',
      preferences: 'Royal blue and ivory formal wear',
    ),
    Customer(
      id: 'C-1002',
      name: 'Hamza Khan',
      phone: '+92 321 770 1201',
      address: 'DHA Phase 5, Lahore',
      notes: 'Needs Eid order priority confirmation.',
      preferences: 'Classic white shalwar kameez',
    ),
    Customer(
      id: 'C-1003',
      name: 'Noor Fatima',
      phone: '+92 333 642 9155',
      address: 'Model Town, Lahore',
      notes: 'Likes extra margin for alterations.',
      preferences: 'Embroidered formal suits',
    ),
  ];

  List<MeasurementProfile> get measurements => [
    MeasurementProfile(
      id: 'M-221',
      customerId: 'C-1001',
      category: 'Female',
      dressType: 'Suit',
      updatedAt: DateTime(2026, 6, 15),
      referenceImages: const ['Front neckline', 'Sleeve embroidery'],
      values: const {
        'Neck': 13.5,
        'Chest': 36,
        'Waist': 30,
        'Hips': 39,
        'Shoulder Width': 15,
        'Sleeve Length': 21,
        'Shirt Length': 42,
        'Trouser Length': 38,
        'Inseam': 27,
        'Outseam': 38,
      },
    ),
    MeasurementProfile(
      id: 'M-222',
      customerId: 'C-1002',
      category: 'Male',
      dressType: 'Shalwar Kameez',
      updatedAt: DateTime(2026, 6, 12),
      referenceImages: const ['Collar style'],
      values: const {
        'Neck': 16,
        'Chest': 41,
        'Waist': 36,
        'Hips': 40,
        'Shoulder Width': 18,
        'Sleeve Length': 24,
        'Shirt Length': 44,
        'Trouser Length': 40,
        'Inseam': 29,
        'Outseam': 40,
      },
    ),
  ];

  List<StaffMember> get staff => const [
    StaffMember(
      id: 'S-01',
      name: 'Usman Dar',
      role: UserRole.manager,
      activeOrders: 12,
      completedOrders: 188,
      rating: 4.8,
    ),
    StaffMember(
      id: 'S-02',
      name: 'Bilal Ahmed',
      role: UserRole.tailor,
      activeOrders: 7,
      completedOrders: 143,
      rating: 4.7,
    ),
    StaffMember(
      id: 'S-03',
      name: 'Sana Riaz',
      role: UserRole.receptionist,
      activeOrders: 4,
      completedOrders: 92,
      rating: 4.6,
    ),
    StaffMember(
      id: 'S-04',
      name: 'Farhan Ali',
      role: UserRole.cashier,
      activeOrders: 3,
      completedOrders: 116,
      rating: 4.9,
    ),
  ];

  List<TailorOrder> get orders => [
    TailorOrder(
      id: 'ORD-2401',
      customerId: 'C-1001',
      customerName: 'Ayesha Malik',
      dressType: 'Female Suit',
      tailorName: 'Bilal Ahmed',
      status: OrderStatus.stitching,
      paymentStatus: PaymentStatus.partiallyPaid,
      dueDate: DateTime(2026, 6, 19),
      amount: 18500,
      paid: 10000,
      notes: 'Hand embroidery on sleeves. Confirm lace before ironing.',
      history: const [
        'Order created by Receptionist',
        'Measurements attached',
        'Assigned to Bilal Ahmed',
        'Moved to Stitching',
      ],
    ),
    TailorOrder(
      id: 'ORD-2402',
      customerId: 'C-1002',
      customerName: 'Hamza Khan',
      dressType: 'Shalwar Kameez',
      tailorName: 'Bilal Ahmed',
      status: OrderStatus.cutting,
      paymentStatus: PaymentStatus.unpaid,
      dueDate: DateTime(2026, 6, 18),
      amount: 9500,
      paid: 0,
      notes: 'Urgent Friday delivery.',
      history: const [
        'Order created',
        'Measurement confirmed',
        'Fabric sent to cutting',
      ],
    ),
    TailorOrder(
      id: 'ORD-2403',
      customerId: 'C-1003',
      customerName: 'Noor Fatima',
      dressType: 'Lehenga',
      tailorName: 'Usman Dar',
      status: OrderStatus.ready,
      paymentStatus: PaymentStatus.paid,
      dueDate: DateTime(2026, 6, 16),
      amount: 42000,
      paid: 42000,
      notes: 'Ready for pickup with invoice.',
      history: const [
        'Quality checked',
        'Payment completed',
        'Delivery alert sent',
      ],
    ),
  ];

  List<NotificationItem> get notifications => const [
    NotificationItem(
      title: 'Delivery ready',
      body: 'ORD-2403 is ready for customer pickup.',
      time: 'Now',
      icon: Icons.inventory_2_outlined,
    ),
    NotificationItem(
      title: 'Payment reminder',
      body: 'ORD-2401 has Rs. 8,500 balance pending.',
      time: '12m',
      icon: Icons.payments_outlined,
    ),
    NotificationItem(
      title: 'Staff assignment',
      body: 'Bilal Ahmed received 2 new orders.',
      time: '1h',
      icon: Icons.assignment_ind_outlined,
    ),
  ];

  Map<String, num> get dashboardMetrics => {
    'Total Orders Today': 18,
    'Revenue Today': 70500,
    'Total Customers': 342,
    'Pending Orders': 26,
  };
}
