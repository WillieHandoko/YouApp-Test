import 'package:flutter/material.dart';
import 'package:youapp_test/ui/widgets/top_back_bar.dart';
import '../../../../core/navigation/app_routes.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../ui/widgets/app_text_field.dart';
import '../../../../ui/widgets/primary_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailC = TextEditingController(text: '');
  final passC  = TextEditingController(text: '');

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopBackBar(),
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.authBg),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Login', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                AppTextField(controller: emailC, hint: 'Input your valid e-mail', keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 12),
                AppTextField(controller: passC, hint: 'Input your password', isPassword: true),
                const SizedBox(height: 16),
                PrimaryButton(
                  text: 'Login',
                  onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.profile),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('No account?'),
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.register),
                      child: const Text('Register here', style: TextStyle(decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
