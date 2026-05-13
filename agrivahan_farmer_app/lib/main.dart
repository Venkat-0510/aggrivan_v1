import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/language_screen.dart';
import 'screens/login_screen.dart';
import 'screens/otp_screen.dart';
import 'screens/location_permission_screen.dart';
import 'screens/home_dashboard.dart';
import 'screens/machinery_categories_screen.dart';
import 'screens/machinery_list_screen.dart';
import 'screens/provider_list_screen.dart';
import 'screens/owner_profile_screen.dart';
import 'screens/booking_form_screen.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/order_tracking_screen.dart';
import 'screens/work_start_screen.dart';
import 'screens/work_progress_screen.dart';
import 'screens/payment_summary_screen.dart';
import 'screens/payment_gateway_screen.dart';
import 'screens/rating_review_screen.dart';
import 'screens/my_orders_screen.dart';
import 'screens/transaction_history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/agri_inputs_home_screen.dart';
import 'screens/agri_input_list_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/vendor_details_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/support_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const AgrivaanApp());
}

class AgrivaanApp extends StatelessWidget {
  const AgrivaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agrivaan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/language': (context) => const LanguageScreen(),
        '/login': (context) => const LoginScreen(),
        '/otp': (context) => const OTPScreen(),
        '/location': (context) => const LocationPermissionScreen(),
        '/home': (context) => const HomeDashboard(),
        '/machinery-categories': (context) => const MachineryCategoriesScreen(),
        '/machinery-list': (context) => const MachineryListScreen(),
        '/providers': (context) => const ProviderListScreen(),
        '/owner-profile': (context) => const OwnerProfileScreen(),
        '/booking-form': (context) => const BookingFormScreen(),
        '/booking-confirmation': (context) => const BookingConfirmationScreen(),
        '/tracking': (context) => const OrderTrackingScreen(),
        '/work-start': (context) => const WorkStartScreen(),
        '/work-progress': (context) => const WorkProgressScreen(),
        '/payment-summary': (context) => const PaymentSummaryScreen(),
        '/payment-gateway': (context) => const PaymentGatewayScreen(),
        '/rating': (context) => const RatingReviewScreen(),
        '/my-orders': (context) => const MyOrdersScreen(),
        '/transactions': (context) => const TransactionHistoryScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/agri-inputs': (context) => const AgriInputsHomeScreen(),
        '/product-list': (context) => const AgriInputListScreen(),
        '/product-details': (context) => const ProductDetailsScreen(),
        '/vendor-details': (context) => const VendorDetailsScreen(),
        '/cart': (context) => const CartScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/support': (context) => const SupportScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
