import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:car_app_x/features/cars_explorer/models/car.dart';
import 'package:car_app_x/features/cars_explorer/widgets/car_list_item.dart';

class CarsScreen extends StatefulWidget {
  const CarsScreen({super.key});

  @override
  State<CarsScreen> createState() => _CarsScreenState();
}

class _CarsScreenState extends State<CarsScreen> {
  final ValueNotifier<ScrollDirection> _scrollDirectionNotifier =
      ValueNotifier<ScrollDirection>(ScrollDirection.idle);

  @override
  void dispose() {
    _scrollDirectionNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: NotificationListener<UserScrollNotification>(
        onNotification: (notification) {
          _scrollDirectionNotifier.value = notification.direction;
          return true;
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.black,
              pinned: true,
              expandedHeight: 120,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
                title: const Text(
                  'EXOTIC CARS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                    fontSize: 24,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final car = mockCars[index];
                    return ValueListenableBuilder<ScrollDirection>(
                      valueListenable: _scrollDirectionNotifier,
                      builder: (context, direction, child) {
                        return CarListItem(
                          car: car,
                          scrollDirection: direction,
                        );
                      },
                    );
                  },
                  childCount: mockCars.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
