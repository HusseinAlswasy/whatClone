// import 'package:flutter/material.dart';
// import 'package:gowa_elmanhag_flutter/core/routing/routes.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/login/login_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/register/register_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/reset_password/forgot_password_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/reset_password/reset_password_done_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/reset_password/set_new_password_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/Auth/presentation/pages/reset_password/verify_code_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/home/presentation/pages/home_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/notifications/presentation/pages/notifications_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/onboarding/presentation/pages/onboarding_screen.dart';
// import 'package:gowa_elmanhag_flutter/features/subscription/presentation/pages/subscription.dart';

// /// AppRouter is responsible for generating routes for navigation.
// /// The generateRoute method can be used with MaterialApp's onGenerateRoute
// /// to handle named route navigation throughout the app.
// class AppRouter {
//   /// Generates a route based on the provided [RouteSettings].
//   /// Currently, no routes are handled and null is always returned.
//   static Route? generateRoute(RouteSettings settings) {
//     switch (settings.name) {
//       case Routes.onBoardingScreen:
//         return MaterialPageRoute(
//           builder: (context) => const OnboardingScreen(),
//         );
//       case Routes.loginScreen:
//         return MaterialPageRoute(builder: (context) => const LoginScreen());
//       case Routes.forgetPasswordScreen:
//         return MaterialPageRoute(
//           builder: (context) => const ForgotPasswordScreen(),
//         );
//       case Routes.verifyCodeScreen:
//         return MaterialPageRoute(
//           builder: (context) => const VerifyCodeScreen(),
//         );
//       case Routes.setNewPasswordScreen:
//         return MaterialPageRoute(
//           builder: (context) => const SetNewPasswordScreen(),
//         );
//       case Routes.resetPasswordDoneScreen:
//         return MaterialPageRoute(
//           builder: (context) => const ResetPasswordDoneScreen(),
//         );
//       case Routes.registerScreen:
//         return MaterialPageRoute(builder: (context) => const RegisterScreen());
//       case Routes.homeScreen:
//         return MaterialPageRoute(builder: (context) => const HomeScreen());
//       case Routes.notificationsScreen:
//         return MaterialPageRoute(
//           builder: (context) => const NotificationsScreen(),
//         );
//         case Routes.subscriptionScreen:
//         return MaterialPageRoute(
//           builder: (context) => const SubscriptionScreen(),
//         );
//     }
//     return null;
//   }
// }
