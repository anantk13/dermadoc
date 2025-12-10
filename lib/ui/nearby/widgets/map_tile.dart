import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:smooth_corner/smooth_corner.dart';

import '../../widgets/basic_card.dart';

class MapTile extends StatelessWidget {
  const MapTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BasicCard(
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          SmoothClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.network(
              "https://picsum.photos/200",
              width: 110,
              height: 110,
            ),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Dr. Hikaru's Clinic",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontSize: 18),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Iconsax.medal,
                    size: 16,
                    color: iconColor,
                  ),
                  SizedBox(width: 4),
                  Text(
                    "MBBS, MD - Dermatology",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 15,
                          color: iconColor.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Iconsax.clock,
                    size: 16,
                    color: iconColor,
                  ),
                  SizedBox(width: 4),
                  Text(
                    "13min away",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontSize: 15,
                          color: iconColor.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
