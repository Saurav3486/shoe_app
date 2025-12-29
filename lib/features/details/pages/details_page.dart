import 'package:test/features/home/data/shoe_data.dart';
import 'package:flutter/material.dart';
import 'package:test/core/constants/app_color.dart';
import 'package:test/core/constants/app_string.dart';
import 'dart:math' as math;

import 'package:test/features/details/controller/details_controller.dart';
import 'package:test/features/favorite/controller/favorite_controller.dart';
import 'package:test/data/models/shoe_model.dart';
import 'package:test/features/cart/controller/cart_controller.dart';
import 'package:get/get.dart';
import 'package:test/routes/name_routes.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  final DetailsController _controller = Get.find<DetailsController>();
  final CartController _cartController = Get.find<CartController>();
  final FavoriteController _favoriteController = Get.find<FavoriteController>();
  late ShoeModel shoe;
  double _sliderValue = 0.5;
  int _selectedSizeIndex = 2; // Default to 40
  String _selectedStandard = "EU";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Retrieve arguments
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is ShoeModel) {
      shoe = args;
    } else {
      // Fallback for direct navigation or testing
      shoe = ShoeModel(
        id: "1",
        name: "Nike Air Jordan",
        description:
            "Air Jordan is an American brand of basketball shoes athletic, casual, and style clothing produced by Nike....",
        price: 849.69,
        imagePath: "",
        brand: "Nike",
      );
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: _buildAppBar(context, theme),
      body: Column(
        children: [
          // Top Section: 360 View
          Expanded(
            flex: 5,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Arc (Visual only)
                Positioned(
                  bottom: 40,
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: 60,
                  child: CustomPaint(
                    painter: ArcPainter(
                      color: AppColor.primaryBlue.withOpacity(0.5),
                    ),
                  ),
                ),

                // Shoe Image with Rotation
                // We rotate around Y axis to simulate 360 view
                Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001) // Perspective
                      ..rotateY((_sliderValue - 0.5) * 2 * math.pi)
                      ..scale(1.6), // Zoom in the image
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: 350,
                      alignment: Alignment.center,
                      child: Image.asset(
                        shoe.imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.shopping_bag,
                            size: 150,
                            color: AppColor.primaryBlue,
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // Custom Slider for 360 control
                Positioned(
                  bottom: 10,
                  left: 30,
                  right: 30,
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 0, // Hide default track
                      activeTrackColor: Colors.transparent,
                      inactiveTrackColor: Colors.transparent,
                      thumbColor: AppColor.primaryBlue,
                      thumbShape: const CustomThumbShape(thumbRadius: 20),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 0,
                      ),
                    ),
                    child: Slider(
                      value: _sliderValue,
                      onChanged: (value) {
                        setState(() {
                          _sliderValue = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Card
          Expanded(
            flex: 6,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.bestSeller,
                      style: TextStyle(
                        color: AppColor.primaryBlue,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          shoe.name,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _favoriteController.toggleFavorite(shoe),
                          child: Obx(
                            () => Icon(
                              _favoriteController.isFavorite(shoe)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: _favoriteController.isFavorite(shoe)
                                  ? Colors.red
                                  : theme.colorScheme.onSurface,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "\$${shoe.price.toStringAsFixed(2)}",
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      shoe.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                        color: isDark
                            ? Colors.grey.shade400
                            : Colors.grey.shade600,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 24),

                    Text(
                      AppString.gallery,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Gallery
                    // Gallery Logic: Find next 3 shoes
                    Builder(
                      builder: (context) {
                        final allShoes = ShoeData.shoes;
                        final currentIndex = allShoes.indexWhere(
                          (s) => s.id == shoe.id,
                        );
                        // If not found (shouldn't happen), default to 0
                        final safeIndex = currentIndex == -1 ? 0 : currentIndex;

                        return Row(
                          children: List.generate(3, (i) {
                            final nextIndex =
                                (safeIndex + 1 + i) % allShoes.length;
                            final nextShoe = allShoes[nextIndex];

                            return GestureDetector(
                              onTap: () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  NameRoutes.details,
                                  arguments: nextShoe,
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 16),
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: theme.scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.transparent,
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Image.asset(
                                    nextShoe.imagePath,
                                    fit: BoxFit.contain,
                                    filterQuality: FilterQuality.high,
                                  ),
                                ),
                              ),
                            );
                          }),
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Size Selector header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppString.size,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: 18,
                          ),
                        ),
                        Row(
                          children: ["EU", "US", "UK"].map((standard) {
                            final isSelected = _selectedStandard == standard;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedStandard = standard;
                                  _selectedSizeIndex =
                                      0; // Reset selection on standard change
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(left: 12),
                                child: Text(
                                  standard,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? theme.colorScheme.onSurface
                                        : theme.colorScheme.onSurface
                                              .withOpacity(0.5),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Size Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          _controller.getSizes(_selectedStandard).length,
                          (index) {
                            final size = _controller.getSizes(
                              _selectedStandard,
                            )[index];
                            final isSelected = index == _selectedSizeIndex;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedSizeIndex = index),
                              child: Container(
                                margin: const EdgeInsets.only(right: 16),
                                width: 48,
                                height: 48,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColor.primaryBlue
                                      : theme.scaffoldBackgroundColor,
                                  shape: BoxShape.circle,
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AppColor.primaryBlue
                                                .withOpacity(0.4),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ]
                                      : [],
                                ),
                                child: Text(
                                  size,
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : (isDark
                                              ? Colors.white70
                                              : Colors.grey.shade600),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Bottom Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppString.price,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? Colors.grey
                                    : Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "\$${shoe.price.toStringAsFixed(2)}",
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              _cartController.addToCart(
                                shoe,
                                _controller.getSizes(
                                  _selectedStandard,
                                )[_selectedSizeIndex],
                                Colors.blue,
                              );
                              Navigator.pushNamed(context, NameRoutes.cart);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColor.primaryBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 50,
                              ),
                              elevation: 8,
                              shadowColor: AppColor.primaryBlue.withOpacity(
                                0.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              AppString.addToCart,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, ThemeData theme) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
      title: Text(
        AppString.mensShoes,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, NameRoutes.cart),
          child: Stack(
            children: [
              Container(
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
              Positioned(
                right: 10,
                top: 10,
                child: Obx(() {
                  if (_cartController.itemCount == 0)
                    return const SizedBox.shrink();
                  return Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Custom Painter to draw the arc line
class ArcPainter extends CustomPainter {
  final Color color;

  ArcPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final path = Path();
    // Move to start left side
    path.moveTo(0, 0);
    // Draw quad bezier curve to right side (downwards arc)
    path.quadraticBezierTo(size.width / 2, size.height, size.width, 0);

    canvas.drawPath(path, paint);

    // Draw dots at ends
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(0, 0), 3, dotPaint);
    canvas.drawCircle(Offset(size.width, 0), 3, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom Thumb Shape to look like the blue button with arrows
class CustomThumbShape extends SliderComponentShape {
  final double thumbRadius;

  const CustomThumbShape({required this.thumbRadius});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(thumbRadius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;

    // Draw Blue Circle Shadow
    final shadowPaint = Paint()
      ..color = sliderTheme.thumbColor!.withOpacity(0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(center + const Offset(0, 4), thumbRadius, shadowPaint);

    // Draw Blue Circle
    final paint = Paint()
      ..color = sliderTheme.thumbColor!
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, thumbRadius, paint);

    // Draw Arrows (using simple lines/path)
    final arrowPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Left Arrow <
    final pathLeft = Path();
    pathLeft.moveTo(center.dx - 4, center.dy - 4);
    pathLeft.lineTo(center.dx - 8, center.dy);
    pathLeft.lineTo(center.dx - 4, center.dy + 4);
    canvas.drawPath(pathLeft, arrowPaint);

    // Right Arrow >
    final pathRight = Path();
    pathRight.moveTo(center.dx + 4, center.dy - 4);
    pathRight.lineTo(center.dx + 8, center.dy);
    pathRight.lineTo(center.dx + 4, center.dy + 4);
    canvas.drawPath(pathRight, arrowPaint);
  }
}
