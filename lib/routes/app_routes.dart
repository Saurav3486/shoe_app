import 'package:get/get.dart';
import 'package:test/features/details/pages/details_page.dart';
import 'package:test/features/home/pages/home_page.dart';
import 'package:test/features/onboarding/pages/onboarding_page.dart';
import 'package:test/features/home/pages/zoom_drawer_page.dart';
import 'package:test/features/cart/pages/cart_page.dart';
import 'package:test/features/favorite/pages/favorite_page.dart';
import 'package:test/features/checkout/pages/checkout_page.dart';
import 'package:test/features/notification/pages/notification_page.dart';
import 'package:test/features/best_sellers/pages/best_sellers_page.dart';
import 'package:test/features/search/pages/search_page.dart';
import 'package:test/features/profile/pages/profile_page.dart';
import 'package:test/features/profile/pages/profile_details_page.dart';
import 'package:test/features/auth/presentation/pages/sign_in_page.dart';
import 'package:test/features/auth/presentation/pages/create_account_page.dart';
import 'package:test/features/auth/presentation/pages/recovery_password_page.dart';
import 'package:test/routes/name_routes.dart';

import 'package:test/features/home/controller/home_binding.dart';
import 'package:test/features/details/controller/details_binding.dart';
import 'package:test/features/cart/controller/cart_binding.dart';
import 'package:test/features/favorite/controller/favorite_binding.dart';
import 'package:test/features/checkout/controller/checkout_binding.dart';
import 'package:test/features/best_sellers/controller/best_sellers_binding.dart';
import 'package:test/features/search/controller/search_binding.dart';
import 'package:test/features/profile/controller/profile_binding.dart';
import 'package:test/features/profile/controller/profile_details_binding.dart';
import 'package:test/features/auth/controller/auth_binding.dart';
import 'package:test/features/notification/controller/notification_binding.dart';
import 'package:test/features/onboarding/controller/onboarding_binding.dart';

class AppPages {
  static final routes = <GetPage>[
    GetPage(
      name: NameRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: NameRoutes.details,
      page: () => const DetailsPage(),
      binding: DetailsBinding(),
    ),
    GetPage(
      name: NameRoutes.cart,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: NameRoutes.favorite,
      page: () => const FavoritePage(),
      binding: FavoriteBinding(),
    ),
    GetPage(
      name: NameRoutes.checkout,
      page: () => const CheckoutPage(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: NameRoutes.notification,
      page: () => const NotificationPage(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: NameRoutes.bestSellers,
      page: () => const BestSellersPage(),
      binding: BestSellersBinding(),
    ),
    GetPage(
      name: NameRoutes.search,
      page: () => const SearchPage(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: NameRoutes.profile,
      page: () => const ProfilePage(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: NameRoutes.profileDetails,
      page: () => const ProfileDetailsPage(),
      binding: ProfileDetailsBinding(),
    ),
    GetPage(
      name: NameRoutes.signIn,
      page: () => const SignInPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: NameRoutes.createAccount,
      page: () => const CreateAccountPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: NameRoutes.recoveryPassword,
      page: () => const RecoveryPasswordPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: NameRoutes.onboarding,
      page: () => const OnboardingPage(),
      binding: OnboardingBinding(),
    ),
  ];
}
