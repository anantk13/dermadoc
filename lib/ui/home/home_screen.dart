import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sih/ui/symptoms/symptoms_screen.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:sih/ui/widgets/basic_card.dart';
import 'package:sih/ui/widgets/custom_appbar.dart';
import 'package:sih/ui/widgets/secondary_button.dart';
import 'package:smooth_corner/smooth_corner.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future takePhoto() async {
    final ImagePicker picker = ImagePicker();
// Capture a photo.
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Dermadoc",
        leadingIcon: Icon(Iconsax.hospital),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(
                  "Start diagnosis",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 18),
                ),
                const SizedBox(width: 8),
                const Icon(Iconsax.arrow_right_3, size: 20),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDiagnoseTiles(
                context,
                Icon(
                  Iconsax.camera,
                  size: 40,
                  color: iconColor.withOpacity(0.8),
                ),
                "Scan Your Skin",
                () async {
                  await takePhoto();
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const SymptomsScreen()));
                },
              ),
              const SizedBox(width: 10),
              _buildDiagnoseTiles(
                context,
                Icon(
                  Iconsax.clipboard_text,
                  size: 40,
                  color: iconColor.withOpacity(0.8),
                ),
                "Tell Your Symptoms",
                () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const SymptomsScreen()));
                },
              ),
            ],
          ),
          const SizedBox(height: 38),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text(
                  "More information",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 18,
                        color: iconColor,
                      ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Iconsax.arrow_right_3,
                  color: Colors.black.withOpacity(0.6),
                  size: 20,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _moreTile(
                context,
                "View Encyclopedia",
                const Icon(Iconsax.book),
              ),
              const SizedBox(width: 10),
              _moreTile(
                context,
                "Dermatologists Nearby",
                const Icon(Iconsax.map),
              ),
              const SizedBox(height: 92),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDiagnoseTiles(
      BuildContext _, icon, String title, Function() onPressed) {
    return Expanded(
      child: ZoomTapAnimation(
        onTap: onPressed,
        child: BasicCard(
          padding: EdgeInsets.zero,
          child: SmoothClipRRect(
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                children: [
                  Transform.translate(
                    offset: const Offset(0, -0),
                    child: Center(
                      // child: Icon(
                      //   (icon as Icon).icon,
                      //   size: 160,
                      //   color: iconColor.withOpacity(0.025),
                      // ),
                      child: Opacity(
                        opacity: 0.2,
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (Rect bounds) => const LinearGradient(
                            stops: [0, 1],
                            colors: [
                              Color.fromARGB(255, 255, 205, 222),
                              Color.fromARGB(255, 207, 177, 255),
                            ],
                          ).createShader(bounds),
                          child: Icon(
                            (icon as Icon).icon,
                            size: 160,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        gradient: RadialGradient(
                            colors: [bgColor, bgColor.withOpacity(0.0)],
                            stops: const [0.3, 1]),
                      ),
                    ),
                  ),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          icon,
                          const SizedBox(height: 8),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: Theme.of(_).textTheme.bodyMedium!.copyWith(
                                  fontSize: 18,
                                ),
                            maxLines: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _moreTile(
    BuildContext context,
    String title,
    Widget icon,
  ) {
    return Expanded(
      child: SecondaryButton(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            icon,
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
