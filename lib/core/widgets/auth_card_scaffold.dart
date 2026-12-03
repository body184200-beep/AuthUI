import 'package:material_ui/material_ui.dart';
import 'package:untitled/core/them/app_colors.dart';
import 'package:untitled/core/them/styles.dart';

class AuthCardScaffold extends StatelessWidget {
  const AuthCardScaffold({
    super.key,
    required this.appBarTitle,
    required this.badgeIcon,
    required this.title,
    required this.subtitle,
    required this.child,
    this.footer,
  });

  final String appBarTitle;
  final IconData badgeIcon;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(appBarTitle, style: AppStyles.font25BlackBold),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.blueLight,
              child: Icon(
                Icons.person_outline_rounded,
                color: AppColors.blue,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.04),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.blueLight,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        badgeIcon,
                        color: AppColors.blue,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(title, style: AppStyles.font38BlueBold),
                    const SizedBox(height: 8),
                    Text(subtitle, style: AppStyles.subtitleGrey),
                    const SizedBox(height: 28),
                    child,
                    if (footer != null) ...[
                      const SizedBox(height: 20),
                      footer!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
