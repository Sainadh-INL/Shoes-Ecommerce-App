import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../data/onboarding_data.dart';
import 'accent_dot.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // top-right decorative blue circle svg
        Positioned(
          top: 0,
          right: 0,
          child: SvgPicture.asset(
            'assets/svg/blue_circle.svg',
            width: 194,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),

              // FIXED HEIGHT instead of Expanded — this removes the dead gap
              SizedBox(
                height: 280,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // faded NIKE text behind shoe
                    Align(
                      alignment: Alignment.center,
                      child: Opacity(
                        opacity: 0.8,
                        child: SvgPicture.asset(
                          'assets/svg/nike_background.svg',
                          width: double.infinity,
                          height: 280,
                          color: Color(0xFFF2F2F2),
                        ),
                      ),
                    ),

                    // accent dot - top left
                    const Positioned(
                      top: 20,
                      left: 20,
                      child: AccentDot(size: 15),
                    ),

                    // accent dot - bottom left
                    const Positioned(
                      bottom: 0,
                      left: 10,
                      child: AccentDot(size: 15),
                    ),

                    // accent dot - bottom right
                    const Positioned(
                      bottom: 0,
                      right: 20,
                      child: AccentDot(size: 15),
                    ),

                    // main shoe image, centered
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        data.image,
                        fit: BoxFit.contain,
                        height: 280,
                        width: double.infinity,
                      ),
                    ),

                    // zoom bubble - only shows if zoomImage is set (page 2)
                    if (data.zoomImage != null)
                      Positioned(
                        bottom: 0,
                        right: 55,
                        child: Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Transform.scale(
                              scale: 2.0,
                              child: Image.asset(
                                data.zoomImage!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 34), // small gap before title
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  height: 56/40,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                data.subtitle,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey[600],
                  height: 32/20,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}