import 'package:material_ui/material_ui.dart';
import 'package:untitled/core/them/styles.dart';
import 'package:untitled/core/widgets/auth_card_scaffold.dart';
import 'package:untitled/features/signup/widgets/text_form_field.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthCardScaffold(
      appBarTitle: 'Sign up',
      badgeIcon: Icons.person_add_outlined,
      title: 'Create Account',
      subtitle: 'Sign up to get started with your account.',
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Already have an account?',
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
      child: const SignUpForm(),
    );
  }
}
