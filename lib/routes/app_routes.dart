import 'package:flutter/material.dart';
import 'package:test/features/details/pages/details_page.dart';
import 'package:test/features/home/pages/zoom_drawer_page.dart';
import 'package:test/features/cart/pages/cart_page.dart';
import 'package:test/features/favorite/pages/favorite_page.dart';
import 'package:test/features/checkout/pages/checkout_page.dart';
import 'package:test/features/notification/pages/notification_page.dart';
import 'package:test/features/best_sellers/pages/best_sellers_page.dart';
import 'package:test/features/search/pages/search_page.dart';
import 'package:test/features/profile/pages/profile_page.dart';
import 'package:test/features/profile/pages/profile_details_page.dart';
import 'package:test/routes/name_routes.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> get routes => {
    NameRoutes.home: (context) => const ZoomDrawerPage(),
    NameRoutes.details: (context) => const DetailsPage(),
    NameRoutes.cart: (context) => const CartPage(),
    NameRoutes.favorite: (context) => const FavoritePage(),
    NameRoutes.checkout: (context) => const CheckoutPage(),
    NameRoutes.notification: (context) => const NotificationPage(),
    NameRoutes.bestSellers: (context) => const BestSellersPage(),
    NameRoutes.search: (context) => const SearchPage(),
    NameRoutes.profile: (context) => const ProfilePage(),
    NameRoutes.profileDetails: (context) => const ProfileDetailsPage(),
  };
}
