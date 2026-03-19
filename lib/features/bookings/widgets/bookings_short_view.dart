import 'package:flutter/material.dart';
import 'package:car_app_x/core/providers/booking_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BookingsShortView extends StatelessWidget {
  const BookingsShortView({super.key});

  @override
  Widget build(BuildContext context) {
    if (bookingController.cart.isEmpty) return const SizedBox();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.red[900]?.withValues(alpha: 0.9),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Bookings',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(
                  bookingController.cart.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Hero(
                      tag: '${bookingController.cart[index].id}_cartTag',
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: bookingController.cart[index].imagePath,
                            fit: BoxFit.cover,
                            errorWidget: (context, error, stackTrace) =>
                                const Icon(Icons.car_crash, color: Colors.white54),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Text(
              bookingController.cart.length.toString(),
              style: TextStyle(
                color: Colors.red[900],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
