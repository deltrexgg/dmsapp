import 'package:flutter/material.dart';

import '../models/restaurant.dart';

/// Realistic-looking demo pickups across Dubai. Coordinates are real places,
/// so the "Open in Google Maps" button lands somewhere sensible.
class DemoData {
  DemoData._();

  static const riderName = 'Hari';
  static const riderId = '#40-2929';
  static const riderVehicle = 'Scooter · DXB 4821';
  static const riderPhone = '+971 50 418 2990';
  static const riderShift = '08:00 – 17:00';
  static const riderLocation = '32nd Street, Al Quoz, Dubai';

  static const List<Restaurant> pickups = [
    Restaurant(
      name: 'Chili & Chai',
      area: 'JLT, Cluster D',
      address: 'Shop 3, Gold Crest Tower, Jumeirah Lakes Towers, Dubai',
      lat: 25.0693,
      lng: 55.1399,
      orders: 6,
      distanceKm: 1.2,
      status: PickupStatus.pending,
      time: 'Pickup by 3:30 PM',
      brandColor: Color(0xFFE5484D),
      items: ['4× Butter chicken', '2× Garlic naan', '6× Masala chai'],
    ),
    Restaurant(
      name: 'Bait Al Mandi',
      area: 'Al Barsha 1',
      address: 'Street 14, near MOE Metro, Al Barsha 1, Dubai',
      lat: 25.1123,
      lng: 55.1960,
      orders: 3,
      distanceKm: 4.8,
      status: PickupStatus.pending,
      time: 'Pickup by 4:15 PM',
      brandColor: Color(0xFFB45309),
      items: ['2× Lamb mandi', '1× Mixed grill', '3× Laban'],
    ),
    Restaurant(
      name: 'Urban Wok',
      area: 'Dubai Marina',
      address: 'Marina Walk, Promenade Level, Dubai Marina, Dubai',
      lat: 25.0805,
      lng: 55.1403,
      orders: 5,
      distanceKm: 2.1,
      status: PickupStatus.pending,
      time: 'Pickup by 4:45 PM',
      brandColor: Color(0xFF0E7490),
      items: ['5× Pad thai', '3× Spring rolls', '2× Thai iced tea'],
    ),
    Restaurant(
      name: 'Zaytoun Grill',
      area: 'Deira',
      address: 'Baniyas Road, near Fish Roundabout, Deira, Dubai',
      lat: 25.2710,
      lng: 55.3095,
      orders: 4,
      distanceKm: 9.6,
      status: PickupStatus.pending,
      time: 'Pickup by 5:30 PM',
      brandColor: Color(0xFF15803D),
      items: ['4× Shawarma platter', '2× Hummus', '4× Fresh juice'],
    ),
    Restaurant(
      name: 'Pavilion Kitchen',
      area: 'Downtown',
      address: 'Boulevard Plaza, Sheikh Mohammed bin Rashid Blvd, Dubai',
      lat: 25.1972,
      lng: 55.2744,
      orders: 7,
      distanceKm: 7.4,
      status: PickupStatus.collected,
      time: 'Collected 1:05 PM',
      brandColor: Color(0xFF6D28D9),
      items: ['7× Lunch boxes'],
    ),
    Restaurant(
      name: 'Saffron House',
      area: 'Business Bay',
      address: 'Bay Square, Building 6, Business Bay, Dubai',
      lat: 25.1857,
      lng: 55.2650,
      orders: 2,
      distanceKm: 6.9,
      status: PickupStatus.collected,
      time: 'Collected 12:20 PM',
      brandColor: Color(0xFFC2410C),
      items: ['2× Biryani family pack'],
    ),
    Restaurant(
      name: 'The Daily Grind',
      area: 'DIFC',
      address: 'Gate Village 4, DIFC, Dubai',
      lat: 25.2110,
      lng: 55.2796,
      orders: 3,
      distanceKm: 8.2,
      status: PickupStatus.collected,
      time: 'Collected 11:40 AM',
      brandColor: Color(0xFF1F2937),
      items: ['3× Flat white', '3× Croissant'],
    ),
    Restaurant(
      name: 'Mezze & More',
      area: 'JBR',
      address: 'The Walk, Rimal 2, Jumeirah Beach Residence, Dubai',
      lat: 25.0785,
      lng: 55.1340,
      orders: 5,
      distanceKm: 2.6,
      status: PickupStatus.collected,
      time: 'Collected 10:55 AM',
      brandColor: Color(0xFF0F766E),
      items: ['5× Mezze platter', '5× Pita basket'],
    ),
  ];

  static int get collectedCount =>
      pickups.where((p) => p.status == PickupStatus.collected).length;

  static int get pendingCount =>
      pickups.where((p) => p.status == PickupStatus.pending).length;

  static int get totalOrders =>
      pickups.fold(0, (sum, p) => sum + p.orders);

  static double get totalDistanceKm =>
      pickups.fold(0.0, (sum, p) => sum + p.distanceKm);
}
