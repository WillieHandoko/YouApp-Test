import 'package:flutter/material.dart';
import '../../../../../core/navigation/app_routes.dart';
import '../../../../../core/theme/app_gradients.dart';
import '../../../../../ui/widgets/app_text_field.dart';
import '../../../../../ui/widgets/primary_button.dart';
import '../../../../../ui/widgets/top_back_bar.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailC = TextEditingController(text: 'johndoe@gmail.com');
  final userC  = TextEditingController(text: 'johndoe123');
  final passC  = TextEditingController(text: '********');
  final confC  = TextEditingController(text: '********');

  @override
  void dispose() {
    emailC.dispose(); userC.dispose(); passC.dispose(); confC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopBackBar(),
      body: Container(
        decoration: const BoxDecoration(gradient: AppGradients.authBg),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Register', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                AppTextField(controller: emailC, hint: 'johndoe@gmail.com', keyboardType: TextInputType.emailAddress),
                const SizedBox(height: 12),
                AppTextField(controller: userC, hint: 'johndoe123'),
                const SizedBox(height: 12),
                AppTextField(controller: passC, hint: '********', isPassword: true),
                const SizedBox(height: 12),
                AppTextField(controller: confC, hint: '********', isPassword: true),
                const SizedBox(height: 16),
                PrimaryButton(
                  text: 'Register',
                  onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.profile),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Have an account?'),
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                      child: const Text('Login here', style: TextStyle(decoration: TextDecoration.underline)),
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
