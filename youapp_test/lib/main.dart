import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:youapp_test/core/navigation/app_routes.dart';
import 'package:youapp_test/features/auth/presentation/pages/chat_thread_page.dart';
import 'core/bindings/initial_binding.dart';

import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/profile/presentation/pages/profile_page.dart';
import 'features/profile/presentation/pages/about_edit_page.dart';
import 'features/profile/presentation/pages/interest_edit_page.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const YouApp());
}

class YouApp extends StatelessWidget {
  const YouApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'YouApp',
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.login,
      getPages: [
        GetPage(name: AppRoutes.login, page: () => const LoginPage()),
        GetPage(name: AppRoutes.register, page: () => const RegisterPage()),
        GetPage(name: AppRoutes.profile, page: () => const ProfilePage(username: '@johndoe')),
        GetPage(name: AppRoutes.aboutEdit, page: () => const AboutEditPage()),
        GetPage(name: AppRoutes.interestEdit, page: () => const InterestEditPage()),
        GetPage(
          name: AppRoutes.chatThread,
          page: () {
            final peerId = Get.parameters['peerId']!;
            return ChatThreadPage(peerUserId: peerId);
          },
        ),
      ],
    );
  }
}