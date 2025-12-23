import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:test/features/home/pages/home_page.dart';
import 'package:test/features/profile/pages/profile_page.dart';

class ZoomDrawerPage extends StatefulWidget {
  const ZoomDrawerPage({super.key});

  @override
  State<ZoomDrawerPage> createState() => ZoomDrawerPageState();
}

class ZoomDrawerPageState extends State<ZoomDrawerPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _borderRadiusAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    // Rotate approximately -6 degrees
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: -6 * (math.pi / 180),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _slideAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0.6, 0)).animate(
          // 60% of screen width
          CurvedAnimation(parent: _controller, curve: Curves.easeIn),
        );

    _borderRadiusAnimation = Tween<double>(
      begin: 0.0,
      end: 24.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleDrawer() {
    if (_controller.isDismissed) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine screen size for sliding
    // final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF1C2031), // Match profile bg
      body: Stack(
        children: [
          // Background / Menu Layer
          ProfilePage(onHomeTap: toggleDrawer),

          // Foreground / Home Content Layer
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform(
                alignment: Alignment.centerLeft,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // Perspective
                  ..translate(
                    _slideAnimation.value.dx *
                        MediaQuery.of(context).size.width,
                    0.0,
                  )
                  ..scale(_scaleAnimation.value)
                  ..rotateZ(_rotationAnimation.value),
                child: GestureDetector(
                  onTap: () {
                    if (_controller.value > 0) toggleDrawer();
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      _borderRadiusAnimation.value,
                    ),
                    clipBehavior: Clip.antiAlias, // Try simple AA
                    child: AbsorbPointer(
                      // Absorb interactions so they don't reach children, but allow GestureDetector to catch the tap
                      absorbing: _controller.isCompleted,
                      child: child,
                    ),
                  ),
                ),
              );
            },
            child: HomePage(onMenuTap: toggleDrawer),
          ),
        ],
      ),
    );
  }
}
