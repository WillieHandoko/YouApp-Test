import 'package:flutter/material.dart';
import 'package:youapp_test/features/auth/presentation/pages/login_page.dart';
import 'package:youapp_test/features/profile/presentation/pages/about_edit_page.dart';
import 'package:youapp_test/features/profile/presentation/pages/interest_edit_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';

class AppRoutes {
  static const login = '/auth/login';
  static const register = '/auth/register';
  static const profile = '/profile';
  static const aboutEdit   = '/profile/about-edit';
  static const interestEdit = '/profile/interest-edit';
  static const chatThread = '/chat/thread';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage(username: '@johndoe'));
        case aboutEdit:
      return MaterialPageRoute(builder: (_) => const AboutEditPage());
        case interestEdit:
      return MaterialPageRoute(builder: (_) => const InterestEditPage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
