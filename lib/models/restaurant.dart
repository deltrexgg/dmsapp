import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum PickupStatus { collected, pending }

extension PickupStatusX on PickupStatus {
  String get label => this == PickupStatus.collected ? 'Collected' : 'Pending';

  Color get color =>
      this == PickupStatus.collected ? AppColors.mint : AppColors.amber;
}

/// A used-cooking-oil collection site (a restaurant the rider collects from).
/// Demo data only.
class Restaurant {
  const Restaurant({
    required this.name,
    required this.area,
    required this.address,
    required this.lat,
    required this.lng,
    required this.litres,
    required this.containers,
    required this.distanceKm,
    required this.status,
    required this.time,
    required this.brandColor,
    this.oilType = 'Used cooking oil',
  });

  final String name;
  final String area;
  final String address;
  final double lat;
  final double lng;

  /// Volume of used oil to collect, in litres.
  final double litres;

  /// Number of jerricans / drums at this site.
  final int containers;

  final double distanceKm;
  final PickupStatus status;

  /// Short time note, e.g. "Collected 2:40 PM" or "Pickup by 4:30 PM".
  final String time;
  final Color brandColor;
  final String oilType;

  String get litresLabel => '${litres.toStringAsFixed(0)} L';

  /// Just the clock part of [time], e.g. "3:30 PM" from "Pickup by 3:30 PM".
  String get shortTime {
    final parts = time.split(' ');
    return parts.length >= 2
        ? parts.sublist(parts.length - 2).join(' ')
        : time;
  }

  /// Two-letter mark for the avatar, e.g. "ZG" for Zaytoun Grill.
  String get initials {
    final words = name.split(' ').where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '?';
    if (words.length == 1) {
      return words.first.substring(0, 1).toUpperCase();
    }
    return (words[0][0] + words[1][0]).toUpperCase();
  }
}
