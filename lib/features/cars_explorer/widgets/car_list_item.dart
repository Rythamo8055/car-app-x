import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:car_app_x/features/cars_explorer/models/car.dart';
import 'package:car_app_x/features/cars_explorer/view/car_details_screen.dart';
import 'package:car_app_x/core/animations/adaptive_offset_effect.dart';
import 'package:car_app_x/core/animations/scroll_entry_effect_wrapper.dart';

class CarListItem extends StatelessWidget {
  final Car car;
  final ScrollDirection scrollDirection;

  const CarListItem({
    super.key,
    required this.car,
    required this.scrollDirection,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollEntryEffectWrapper(
      scrollDirection: scrollDirection,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 600),
              reverseTransitionDuration: const Duration(milliseconds: 400),
              pageBuilder: (context, animation, secondaryAnimation) {
                return FadeTransition(
                  opacity: animation,
                  child: CarDetailsScreen(car: car),
                );
              },
            ),
          );
        },
        child: Container(
          height: 250,
          margin: const EdgeInsets.only(bottom: 32),
          child: Stack(
            children: [
              // Background Card
              Positioned.fill(
                top: 50,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Hero(
                        tag: '${car.id}_brand',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            car.brand.toUpperCase(),
                            style: TextStyle(
                              color: Colors.red[400],
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Hero(
                        tag: '${car.id}_title',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            car.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.speed, color: Colors.white.withValues(alpha: 0.6), size: 16),
                          const SizedBox(width: 4),
                          Text(car.speed, style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
                          const SizedBox(width: 16),
                          Icon(Icons.monetization_on_outlined, color: Colors.white.withValues(alpha: 0.6), size: 16),
                          const SizedBox(width: 4),
                          Text(car.price, style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
                        ],
                      )
                    ],
                  ),
                ),
              ),
              
              // Animated Car Image with Parallax
              Positioned(
                top: -20,
                right: -20,
                left: 20,
                bottom: 80,
                child: Hero(
                  tag: '${car.id}_image',
                  child: AdaptiveOffsetEffect(
                    width: MediaQuery.of(context).size.width,
                    height: 250,
                    offsetMultiplier: 0.5,
                    child: CachedNetworkImage(
                      imageUrl: car.imagePath,
                      fit: BoxFit.contain,
                      errorWidget: (context, error, stackTrace) => 
                        const Icon(Icons.directions_car, size: 150, color: Colors.white54),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
