import 'package:flutter/material.dart';
import 'package:car_app_x/features/video_feed/view/video_feed_screen.dart';
import 'package:car_app_x/features/cars_explorer/view/cars_screen.dart';
import 'package:car_app_x/features/bookings/widgets/bookings_short_view.dart';
import 'package:car_app_x/features/bookings/widgets/bookings_details_view.dart';
import 'package:car_app_x/core/widgets/glass_nav_bar.dart';
import 'package:car_app_x/core/providers/booking_controller.dart';

class AppScaffold extends StatefulWidget {
  const AppScaffold({super.key});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  int _currentIndex = 1; // Start on Cars Screen
  final PageController _pageController = PageController(initialPage: 1);

  final List<Widget> _screens = [
    const VideoFeedScreen(),
    const CarsScreen(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedBuilder(
            animation: bookingController,
            builder: (context, _) {
              final isExpanded = bookingController.appState == AppState.cart;
              final hasItems = bookingController.cart.isNotEmpty;
              final cartBarHeight = 90.0;
              final navBarHeight = 90.0 + MediaQuery.of(context).padding.bottom;

              return Stack(
                children: [
                  // Panel 1: Main Screens (PageView)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    top: isExpanded ? -constraints.maxHeight + cartBarHeight : 0,
                    bottom: isExpanded ? constraints.maxHeight - cartBarHeight : 0,
                    left: 0,
                    right: 0,
                    child: Stack(
                      children: [
                        PageView(
                          controller: _pageController,
                          physics: const BouncingScrollPhysics(),
                          onPageChanged: (index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          children: _screens,
                        ),
                        // Dark dimming overlay when cart expands
                        if (isExpanded)
                          Positioned.fill(
                            child: GestureDetector(
                              onTap: () => bookingController.changeState(AppState.normal),
                              child: Container(color: Colors.black54),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Panel 2: Floating Nav Bar
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    left: 0,
                    right: 0,
                    bottom: isExpanded ? -150 : 0,
                    child: GlassNavBar(
                      selectedIndex: _currentIndex,
                      onItemSelected: _onItemTapped,
                    ),
                  ),

                  // Panel 3: Bookings Bar / Expanded Cart
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    bottom: isExpanded
                        ? 0
                        : (!hasItems ? -300 : navBarHeight + 20),
                    left: isExpanded ? 0 : 20,
                    right: isExpanded ? 0 : 20,
                    height: isExpanded ? constraints.maxHeight : 80,
                    child: IgnorePointer(
                      ignoring: !hasItems,
                      child: GestureDetector(
                        onVerticalDragUpdate: (details) {
                          if (details.primaryDelta! < -0.7) {
                            bookingController.changeState(AppState.cart);
                          } else if (details.primaryDelta! > 12) {
                            bookingController.changeState(AppState.normal);
                          }
                        },
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: isExpanded
                              ? const BookingsDetailsView(key: ValueKey('expanded'))
                              : const BookingsShortView(key: ValueKey('short')),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
