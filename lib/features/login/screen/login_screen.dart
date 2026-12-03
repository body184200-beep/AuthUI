import 'package:material_ui/material_ui.dart';
import 'package:untitled/core/them/styles.dart';
import 'package:untitled/core/widgets/auth_card_scaffold.dart';
import 'package:untitled/features/login/widgets/text_form_field.dart';
import 'package:untitled/features/signup/screen/signup_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthCardScaffold(
      appBarTitle: 'Log in',
      badgeIcon: Icons.lock_person_outlined,
      title: 'Welcome Back',
      subtitle: 'Sign in to your account to continue.',
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Don't have an account?",
            style: AppStyles.subtitleGrey,
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SignupScreen(),
                ),
              );
            },
            child: const Text(
              'Sign Up',
              style: AppStyles.linkBlueBold,
            ),
          ),
        ],
      ),
      child: const LogInForm(),
    );
  }
}
