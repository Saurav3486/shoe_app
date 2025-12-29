import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:flutter_svg/flutter_svg.dart'; // removed unused import
import 'package:test/core/constants/app_string.dart';
import 'package:test/core/constants/app_color.dart';
import 'package:test/core/constants/app_image.dart';
import 'package:test/features/onboarding/controller/onboarding_controller.dart';
import 'package:test/widgets/custom_button.dart'; // Assumed path, will verify

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final OnboardingController controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ----- PAGE VIEW (ALL SCREENS) -----
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: (i) {
                  controller.setCurrentIndex(
                    i,
                  ); // Still need to rebuild for local state if purely local, but here we use Obx or just setState as requested
                },
                children: [
                  _buildFirstPage(context, textTheme, theme),
                  _buildSecondPage(context, textTheme, theme),
                  _buildThirdPage(context, textTheme, theme),
                ],
              ),
            ),

            // ----- INDICATOR + BUTTON -----
            Padding(
              padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: 3,
                    effect: ExpandingDotsEffect(
                      dotHeight: 6.h,
                      dotWidth: 6.w,
                      expansionFactor: 3,
                      spacing: 6.w,
                      dotColor: AppColor.colorA4CDF6,
                      activeDotColor: AppColor.appBlue,
                    ),
                  ),
                  SizedBox(
                    height: 50.h,
                    child: Obx(
                      () => CustomButton(
                        text: controller.currentIndex.value == 2
                            ? 'Get Started'
                            : 'Next',
                        onPressed: () {
                          controller.next();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- FIRST PAGE (YOUR DESIGN) ----------------

  Widget _buildFirstPage(
    BuildContext context,
    TextTheme textTheme,
    ThemeData theme,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(AppImages.eqlipsImage),
        ),
        Positioned(
          top: 130.h,
          child: Text(
            'NIKE',
            style: TextStyle(
              fontSize: 160,
              fontWeight: FontWeight.w900,
              letterSpacing: 5,
              color: AppColor.colorF2F2F2,
            ),
          ),
        ),
        Positioned(
          top: 120.h,
          left: 25.w,
          child: Transform.rotate(
            angle: -0.02,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(AppImages.onboarding1),
                Positioned(top: 30.h, child: Image.asset(AppImages.fadeImage)),
              ],
            ),
          ),
        ),
        Positioned(
          top: 370.h,
          right: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),

        Positioned(
          top: 450.h,
          left: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),
        Positioned(
          top: 140.h,
          left: 46.w,
          child: CircleAvatar(
            radius: 9.r,
            backgroundColor: AppColor.colorA4CDF6,
          ),
        ),

        // >>> TEXT BLOCK (FIXED: no overflow) <<<
        Positioned(
          bottom: 30.h,
          left: 24.w,
          child: Column(
            mainAxisSize: MainAxisSize.min, // important to avoid overflow
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.startJourneyWithNike,
                style: textTheme.displayLarge?.copyWith(
                  fontSize: 40.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : AppColor.secondary,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                AppString.fashionableCollection,
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w300,
                  color: AppColor.color707B81,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- SECOND PAGE (MAKE YOUR OWN DESIGN) ----------------
  Widget _buildSecondPage(
    BuildContext context,
    TextTheme textTheme,
    ThemeData theme,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(AppImages.eqlipsImage),
        ),
        Positioned(
          top: 130.h,
          child: Text(
            'NIKE',
            style: TextStyle(
              fontSize: 160,
              fontWeight: FontWeight.w900,
              letterSpacing: 5,
              color: AppColor.colorF2F2F2,
            ),
          ),
        ),
        Positioned(
          top: 120.h,
          left: 25.w,
          child: Transform.rotate(
            angle: -0.02,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(AppImages.onboarding2),
                Positioned(top: 30.h, child: Image.asset(AppImages.fadeImage)),
                // 🔹 Circular Zoom View
                Positioned(
                  right: 20,
                  bottom: 8,
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 5),
                    ),
                    child: ClipOval(
                      child: Transform.scale(
                        scale: 1.8, // 🔍 zoom strength
                        child: Image.asset(
                          AppImages.onboarding2,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 370.h,
          right: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),
        Positioned(
          top: 450.h,
          left: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),
        Positioned(
          top: 140.h,
          left: 46.w,
          child: CircleAvatar(
            radius: 9.r,
            backgroundColor: AppColor.colorA4CDF6,
          ),
        ),
        // >>> TEXT BLOCK (FIXED: no overflow) <<<
        Positioned(
          bottom: 30.h,
          left: 24.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Follow Latest\nStyle Shoes',
                style: textTheme.displayLarge?.copyWith(
                  fontSize: 40.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : AppColor.secondary,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'There Are Many Beautiful And\nAttractive Plants To Your Room',
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w300,
                  color: AppColor.color707B81,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------- THIRD PAGE (MAKE YOUR OWN DESIGN) ----------------
  Widget _buildThirdPage(
    BuildContext context,
    TextTheme textTheme,
    ThemeData theme,
  ) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Image.asset(AppImages.eqlipsImage),
        ),
        Positioned(
          top: 130.h,
          child: Text(
            'NIKE',
            style: TextStyle(
              fontSize: 160,
              fontWeight: FontWeight.w900,
              letterSpacing: 5,
              color: AppColor.colorF2F2F2,
            ),
          ),
        ),
        Positioned(
          top: 120.h,
          left: 25.w,
          child: Transform.rotate(
            angle: -0.02,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(AppImages.onboarding3),
                Positioned(top: 30.h, child: Image.asset(AppImages.fadeImage)),
              ],
            ),
          ),
        ),
        Positioned(
          top: 370.h,
          right: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),
        Positioned(
          top: 450.h,
          left: 40.w,
          child: CircleAvatar(radius: 7.r, backgroundColor: AppColor.appBlue),
        ),
        Positioned(
          top: 140.h,
          left: 46.w,
          child: CircleAvatar(
            radius: 9.r,
            backgroundColor: AppColor.colorA4CDF6,
          ),
        ),
        // >>> TEXT BLOCK (FIXED: no overflow) <<<
        Positioned(
          bottom: 30.h,
          left: 24.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Summer Shoes\nNike 2022',
                style: textTheme.displayLarge?.copyWith(
                  fontSize: 40.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : AppColor.secondary,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Amet Minim Lit Nodeseru Saku\nNandu sit Alique Dolor',
                style: textTheme.bodyMedium?.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w300,
                  color: AppColor.color707B81,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
