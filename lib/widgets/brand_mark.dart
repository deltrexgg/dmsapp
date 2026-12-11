import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The DMS wordmark: a rounded navy tile with a pin/box glyph, then "DMS".
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(Icons.local_shipping_rounded,
              color: AppColors.brand, size: 20),
        ),
        if (!compact) ...[
          const SizedBox(width: 10),
          const Text(
            'DMS',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
              color: AppColors.ink,
            ),
          ),
        ],
      ],
    );
  }
}
