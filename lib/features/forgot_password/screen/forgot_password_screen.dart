import 'package:material_ui/material_ui.dart';
import 'package:untitled/core/them/styles.dart';
import 'package:untitled/core/widgets/auth_card_scaffold.dart';
import 'package:untitled/features/forgot_password/widgets/forgot_password_form.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthCardScaffold(
      appBarTitle: 'Forgot Password',
      badgeIcon: Icons.lock_reset_rounded,
      title: 'Reset Password',
      subtitle:
          "Enter your email address and we'll send you a link to reset your password.",
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Remember your password?',
            style: AppStyles.subtitleGrey,
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              'Log In',
              style: AppStyles.linkBlueBold,
            ),
          ),
        ],
      ),
      child: const ForgotPasswordForm(),
    );
  }
}
