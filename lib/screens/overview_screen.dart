import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/restaurant.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/stat_tile.dart';
import 'detail_screen.dart';

class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pickups = DemoData.pickups;
    final collected = DemoData.collectedCount;
    final pending = DemoData.pendingCount;
    final total = collected + pending;
    final progress = total == 0 ? 0.0 : collected / total;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          // Header
          Row(
            children: [
              const BrandMark(compact: true),
              const Spacer(),
              _IconButton(
                icon: Icons.notifications_none,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Today’s overview',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Good afternoon, ${DemoData.riderName}. Here’s your collection route.',
            style: const TextStyle(fontSize: 14.5, color: AppColors.muted),
          ),
          const SizedBox(height: 20),

          // Hero stats
          Row(
            children: [
              Expanded(
                child: StatTile(
                  value: '$collected',
                  label: 'Collected',
                  icon: Icons.check_circle_outline,
                  accent: AppColors.mint,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatTile(
                  value: '$pending',
                  label: 'Still to collect',
                  icon: Icons.schedule_rounded,
                  accent: AppColors.amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Day progress + mini stats
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Day progress',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mint,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.paper,
                    valueColor:
                        const AlwaysStoppedAnimation(AppColors.mint),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MiniStat(
                      value: '${DemoData.totalLitres.toStringAsFixed(0)} L',
                      label: 'Oil',
                      icon: Icons.water_drop_outlined,
                    ),
                    MiniStat(
                      value:
                          '${DemoData.totalDistanceKm.toStringAsFixed(1)} km',
                      label: 'Route',
                      icon: Icons.route_rounded,
                    ),
                    MiniStat(
                      value: DemoData.riderShift,
                      label: 'Shift',
                      icon: Icons.access_time_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),

          Row(
            children: [
              const Text(
                'Collections',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.ink,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '${pickups.length}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Pickup list
          ...pickups.map(
            (r) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RestaurantCard(
                restaurant: r,
                onTap: () => _openDetail(context, r),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openDetail(BuildContext context, Restaurant r) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailScreen(restaurant: r)),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.line),
          ),
          child: Icon(icon, size: 20, color: AppColors.ink),
        ),
      ),
    );
  }
}
