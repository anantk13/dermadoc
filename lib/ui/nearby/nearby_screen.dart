import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sih/ui/widgets/basic_card.dart';
import 'package:sih/ui/widgets/custom_appbar.dart';
import 'package:smooth_corner/smooth_corner.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import 'widgets/map_tile.dart';

class NearbyScreen extends StatelessWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Nearby",
        leadingIcon: Icon(Iconsax.map),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 24),
          AspectRatio(
              aspectRatio: 1,
              child: BasicCard(
                padding: EdgeInsets.zero,
                child: SmoothClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  smoothness: 0.6,
                  child: Image.network("https://picsum.photos/800"),
                ),
              )),
          const SizedBox(height: 32),
          for (int i = 0; i < 3; i++)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: ZoomTapAnimation(child: MapTile()),
            ),
          const SizedBox(height: 90),
        ],
      ),
    );
  }
}
