import 'package:flutter/material.dart';
import '../../core/utils/app_theme.dart';
import '../../core/utils/space_extension.dart';
import '../widgets/signin_screen_widgets/signin_footer.dart';
import '../widgets/signin_screen_widgets/signin_form.dart';
import '../widgets/signin_screen_widgets/signin_header.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          children: [
            const SigninHeader(),
            32.vertical,
            const SigninForm(),
            24.vertical,
            const SigninFooter(),
          ],
        ),
      ),
    );
  }
}