import 'package:flutter/material.dart';
import 'package:car_app_x/features/cars_explorer/models/car.dart';
import 'package:car_app_x/core/animations/adaptive_offset_effect.dart';
import 'package:car_app_x/core/animations/animate_in_effect.dart';
import 'package:car_app_x/core/animations/fade_in_effect.dart';
import 'package:car_app_x/core/providers/booking_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CarDetailsScreen extends StatefulWidget {
  final Car car;

  const CarDetailsScreen({super.key, required this.car});

  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen> {
  late String _currentHeroTag;

  @override
  void initState() {
    super.initState();
    _currentHeroTag = '${widget.car.id}_image';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F12),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: FadeInEffect(
          intervalStart: 0.5,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 100 + MediaQuery.of(context).padding.bottom,
        padding: EdgeInsets.only(
          left: 24, 
          right: 24, 
          top: 16, 
          bottom: MediaQuery.of(context).padding.bottom + 16
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF0F0F12).withValues(alpha: 0.9),
          border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1))),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: () {
            bookingController.addCar(widget.car);
            setState(() {
              _currentHeroTag = '${widget.car.id}_cartTag';
            });
            // Delay pop slightly so state updates the Hero tag before transition
            Future.delayed(const Duration(milliseconds: 50), () {
              if (mounted) Navigator.pop(context);
            });
          },
          child: const Text(
            'BOOK NOW',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E212A), Color(0xFF0F0F12)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).padding.top + kToolbarHeight + 40),
                
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Hero(
                    tag: _currentHeroTag,
                    child: AdaptiveOffsetEffect(
                      width: MediaQuery.of(context).size.width,
                      height: 300,
                      offsetMultiplier: 0.5,
                      child: CachedNetworkImage(
                        imageUrl: widget.car.imagePath,
                        fit: BoxFit.contain,
                        errorWidget: (context, error, stackTrace) => 
                          const Icon(Icons.directions_car, size: 200, color: Colors.white54),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Hero(
                        tag: '${widget.car.id}_brand',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            widget.car.brand.toUpperCase(),
                            style: TextStyle(
                              color: Colors.red[400],
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 4,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Hero(
                        tag: '${widget.car.id}_title',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            widget.car.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              height: 1.1,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      AnimateInEffect(
                        intervalStart: 0.2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildSpecItem(Icons.speed, 'Top Speed', widget.car.speed),
                            _buildSpecItem(Icons.settings, 'Engine', widget.car.engine),
                            _buildSpecItem(Icons.monetization_on_outlined, 'Price', widget.car.price),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      AnimateInEffect(
                        intervalStart: 0.4,
                        child: Text(
                          'DESCRIPTION',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      AnimateInEffect(
                        intervalStart: 0.6,
                        child: Text(
                          widget.car.description,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white.withValues(alpha: 0.5), size: 16),
            const SizedBox(width: 8),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

