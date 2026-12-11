import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/restaurant.dart';
import '../services/maps_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/route_map.dart';
import '../widgets/status_pill.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.restaurant});

  final Restaurant restaurant;

  Future<void> _directions(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final ok = await openDirections(restaurant);
      if (!ok) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Couldn’t open Google Maps.')),
        );
      }
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('No map app found to open directions.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = restaurant;
    final topPad = MediaQuery.of(context).padding.top;

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Map header with back button + status pill on top of it.
            Stack(
              children: [
                const RouteMap(height: 220),
                Positioned(
                  top: topPad + 8,
                  left: 12,
                  right: 12,
                  child: Row(
                    children: [
                      _RoundButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: StatusPill(status: r.status),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Content sheet, pulled up slightly so its rounded top overlaps
            // the map. It paints after the map, so it sits cleanly on top.
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.paper,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name card — always on white, so it's clearly readable.
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: r.brandColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              r.initials,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: r.brandColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  r.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                    color: AppColors.ink,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  r.area,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Address
                    _Card(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.location_on_rounded,
                              color: AppColors.brand, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              r.address,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.4,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Quick facts
                    Row(
                      children: [
                        Expanded(
                          child: _Fact(
                            icon: Icons.water_drop_outlined,
                            value: r.litresLabel,
                            label: 'Used oil',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _Fact(
                            icon: Icons.inventory_2_outlined,
                            value: '${r.containers}',
                            label: 'Cans',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _Fact(
                            icon: Icons.schedule_rounded,
                            value: r.shortTime,
                            label: r.status == PickupStatus.collected
                                ? 'Collected'
                                : 'Pickup',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Primary action: open real directions.
                    FilledButton.icon(
                      onPressed: () => _directions(context),
                      icon: const Icon(Icons.navigation_rounded, size: 20),
                      label: const Text('Open in Google Maps'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text('Demo only — collection not changed.'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check_rounded, size: 20),
                      label: const Text('Mark as collected'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        minimumSize: const Size.fromHeight(52),
                        side: const BorderSide(color: AppColors.line),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),

                    const Text(
                      'Collection details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _Card(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _DetailRow(
                            icon: Icons.water_drop_outlined,
                            label: 'Volume',
                            value: r.litresLabel,
                          ),
                          const Divider(height: 1, color: AppColors.line),
                          _DetailRow(
                            icon: Icons.inventory_2_outlined,
                            label: 'Containers',
                            value: '${r.containers} jerricans',
                          ),
                          const Divider(height: 1, color: AppColors.line),
                          _DetailRow(
                            icon: Icons.opacity,
                            label: 'Oil type',
                            value: r.oilType,
                          ),
                          const Divider(height: 1, color: AppColors.line),
                          _DetailRow(
                            icon: Icons.factory,
                            label: 'Drop-off',
                            value: DemoData.dropOff,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: child,
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, size: 20, color: AppColors.ink),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Icon(icon, size: 19, color: AppColors.muted),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11.5, color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 19, color: AppColors.muted),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.muted,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
