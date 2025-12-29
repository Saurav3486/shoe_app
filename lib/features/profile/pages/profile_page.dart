import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/features/profile/controller/profile_controller.dart';
import 'package:test/routes/name_routes.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback? onHomeTap;
  const ProfilePage({super.key, this.onHomeTap});

  @override
  Widget build(BuildContext context) {
    // This page is always dark as per requirements
    const backgroundColor = Color(0xFF1C2031);
    const textColor = Colors.white;

    // Inject Controller
    final profileController = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24.0, top: 40.0, bottom: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info
              CircleAvatar(
                radius: 35,
                backgroundColor: Colors.grey.shade300,
                backgroundImage: const AssetImage(
                  'assets/images/home/profile_pic.png',
                ), // Placeholder or letter
                // Fallback if image not found or just use letter for now as requested
                onBackgroundImageError: (_, __) {},
                child: Obx(
                  () => Text(
                    profileController.name.value.isNotEmpty
                        ? profileController.name.value[0]
                        : 'A',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Hey, 👋',
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => Text(
                  profileController.name.value,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Menu Items
              _buildMenuItem(context, Icons.person_outline, 'Profile', () {
                Navigator.pushNamed(context, NameRoutes.profileDetails);
              }),
              _buildMenuItem(context, Icons.home_outlined, 'Home Page', () {
                if (onHomeTap != null) {
                  onHomeTap!();
                } else {
                  Navigator.pop(context);
                }
              }),
              _buildMenuItem(
                context,
                Icons.shopping_bag_outlined,
                'My Cart',
                () {
                  Navigator.pushNamed(context, NameRoutes.cart);
                },
              ),
              _buildMenuItem(context, Icons.favorite_outline, 'Favorite', () {
                Navigator.pushNamed(context, NameRoutes.favorite);
              }),
              _buildMenuItem(
                context,
                Icons.local_shipping_outlined,
                'Orders',
                () {},
              ),
              _buildMenuItem(
                context,
                Icons.notifications_outlined,
                'Notifications',
                () {
                  Navigator.pushNamed(context, NameRoutes.notification);
                },
              ),

              const Spacer(),

              // Sign Out
              Divider(color: Colors.white.withOpacity(0.2), endIndent: 180),
              const SizedBox(height: 20),
              _buildMenuItem(context, Icons.logout, 'Sign Out', () {
                Navigator.pushNamed(context, NameRoutes.signIn);
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.white.withOpacity(0.6), size: 24),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
