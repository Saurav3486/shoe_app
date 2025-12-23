import 'package:flutter/material.dart';
import 'package:test/core/constants/app_color.dart';
import 'package:test/core/constants/app_string.dart';
import 'package:test/features/home/controller/home_controller.dart';
import 'package:test/features/home/data/shoe_data.dart';
import 'package:test/features/cart/controller/cart_controller.dart';
import 'package:get/get.dart';
import 'package:test/routes/name_routes.dart';

class HomePage extends StatefulWidget {
  final VoidCallback? onMenuTap;
  const HomePage({super.key, this.onMenuTap});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController _controller = HomeController();
  String _currentAddress = "Loading...";

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    try {
      final address = await _controller.getCurrentLocation();
      setState(() {
        _currentAddress = address ?? "Unknown";
      });
    } catch (e) {
      setState(() {
        _currentAddress = "Location Error";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ensure CartController is registered
    if (!Get.isRegistered<CartController>()) {
      Get.put(CartController());
    }

    // Determine screen size for responsiveness if needed, but standard layout works.
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: _buildAppBar(theme),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(theme, isDark),
            const SizedBox(height: 24),
            _buildBrandCategories(theme, isDark),
            const SizedBox(height: 24),
            _buildSectionHeader(
              AppString.popularShoes,
              AppString.seeAll,
              theme,
              onSeeAllTap: () =>
                  Navigator.pushNamed(context, NameRoutes.bestSellers),
            ),
            const SizedBox(height: 16),
            _buildPopularShoesList(theme),
            const SizedBox(height: 24),
            _buildSectionHeader(AppString.newArrivals, AppString.seeAll, theme),
            const SizedBox(height: 16),
            _buildNewArrivalsCard(theme),
            const SizedBox(height: 80), // Space for bottom bar
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(theme, isDark),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, NameRoutes.cart);
        },
        backgroundColor: AppColor.primaryBlue,
        shape: const CircleBorder(),
        elevation: 4,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.shopping_bag_outlined, color: Colors.white),
            Positioned(
              right: 0,
              top: 0,
              child: GetX<CartController>(
                builder: (controller) {
                  if (controller.itemCount == 0) return const SizedBox.shrink();
                  return Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    return AppBar(
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.grid_view_rounded,
          color: theme.colorScheme.onSurface,
        ),
      ),
      title: Column(
        children: [
          Text(
            AppString.storeLocation,
            style: theme.textTheme.bodySmall?.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, color: Colors.red, size: 16),
              const SizedBox(width: 4),
              Text(
                _currentAddress,
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 14),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, NameRoutes.cart),
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.shopping_bag_outlined,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: GetX<CartController>(
                builder: (controller) {
                  if (controller.itemCount == 0) return const SizedBox.shrink();
                  return Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        readOnly: true,
        textAlignVertical: TextAlignVertical.center,
        onTap: () {
          Navigator.pushNamed(context, NameRoutes.search);
        },
        decoration: InputDecoration(
          hintText: AppString.lookingForShoes,
          hintStyle: TextStyle(
            color: isDark ? Colors.grey : Colors.grey.shade400,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: isDark ? Colors.white70 : Colors.black54,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          isDense: true,
          constraints: const BoxConstraints(maxHeight: 48),
        ),
      ),
    );
  }

  Widget _buildBrandCategories(ThemeData theme, bool isDark) {
    final brands = ["Nike", "Puma", "Under Armour", "Adidas", "Converse"];
    // Using icons as placeholders for brand logos
    final icons = [
      Icons.check,
      Icons.pets,
      Icons.shield,
      Icons.waves,
      Icons.star,
    ];

    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: brands.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColor.primaryBlue
                  : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                if (!isSelected)
                  BoxShadow(
                    color: isDark
                        ? Colors.black12
                        : Colors.grey.withOpacity(0.2), // Increased opacity
                    blurRadius: 8, // Increased blur
                    offset: const Offset(0, 4), // Increased offset
                  ),
              ],
            ),
            alignment: Alignment.center,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: isSelected
                      ? Colors.white
                      : (isDark ? Colors.grey.shade800 : Colors.grey.shade200),
                  child: Icon(
                    icons[index],
                    size: 14,
                    color: isSelected
                        ? Colors.black
                        : theme.colorScheme.onSurface,
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 8),
                  Text(
                    brands[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String action,
    ThemeData theme, {
    VoidCallback? onSeeAllTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: theme.textTheme.titleMedium?.copyWith(fontSize: 18)),
        TextButton(
          onPressed: onSeeAllTap ?? () {},
          child: Text(
            action,
            style: TextStyle(
              color: AppColor.primaryBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPopularShoesList(ThemeData theme) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: ShoeData.shoes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final shoe = ShoeData.shoes[index];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                debugPrint("Tapped on ${shoe.name}");
                Navigator.pushNamed(
                  context,
                  NameRoutes.details,
                  arguments: shoe,
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 157,
                height: 201,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2), // Increased opacity
                      blurRadius: 10, // Increased blur
                      offset: const Offset(0, 5), // Increased offset
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Placeholder
                    Expanded(
                      child: Center(
                        child: Image.asset(
                          shoe.imagePath,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.shopping_bag,
                              size: 80,
                              color: theme.colorScheme.primary.withOpacity(0.5),
                            );
                          },
                        ),
                      ),
                    ),
                    Text(
                      AppString.bestSeller,
                      style: TextStyle(
                        color: AppColor.primaryBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      shoe.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${shoe.price.toStringAsFixed(2)}",
                          style: theme.textTheme.titleMedium,
                        ),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColor.primaryBlue,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNewArrivalsCard(ThemeData theme) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            debugPrint("Tapped on New Arrival");
            final newArrivalShoe = ShoeData.shoes.firstWhere(
              (element) => element.isNewArrival,
              orElse: () => ShoeData.shoes.first,
            );
            Navigator.pushNamed(
              context,
              NameRoutes.details,
              arguments: newArrivalShoe,
            );
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: double.infinity,
            height: 120,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2), // Increased opacity
                  blurRadius: 10, // Increased blur
                  offset: const Offset(0, 5), // Increased offset
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppString.bestChoice,
                        style: TextStyle(
                          color: AppColor.primaryBlue,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Nike Air Jordan",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "\$849.69",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  "assets/images/home/nike_air_jordan.png",
                  height: 80,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.shopping_cart,
                      size: 60,
                      color: theme.colorScheme.primary.withOpacity(0.5),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(ThemeData theme, bool isDark) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: theme.colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.home_outlined, color: AppColor.primaryBlue),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NameRoutes.favorite);
            },
            icon: Icon(
              Icons.favorite_outline,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(width: 48), // Space for FAB
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, NameRoutes.notification);
            },
            icon: Icon(
              Icons.notifications_outlined,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          IconButton(
            onPressed: () {
              if (widget.onMenuTap != null) {
                widget.onMenuTap!();
              } else {
                Navigator.pushNamed(context, NameRoutes.profile);
              }
            },
            icon: Icon(
              Icons.person_outline,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}
