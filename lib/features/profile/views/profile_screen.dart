import 'package:elkood_store/common_imports.dart';

import '../../../core/localization/language_service.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Get.find<LanguageService>();

    return Scaffold(
      body: Obx(() {
        final user = controller.user.value;
        if (user == null) return const SizedBox.shrink();

        String orDash(String value) =>
            value.trim().isEmpty ? l10n.notProvided : value;

        return RefreshIndicator(
          onRefresh: controller.refreshProfile,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _Header(
                initials: user.initials,
                name: user.fullName.capitalize!,
                username: user.username,
              ),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children:
                      [
                            _Section(
                              children: [
                                _InfoTile(
                                  icon: Icons.tag_rounded,
                                  label: l10n.userId,
                                  value: '${user.id}',
                                ),
                                _InfoTile(
                                  icon: Icons.email_outlined,
                                  label: l10n.email,
                                  value: orDash(user.email),
                                ),
                                _InfoTile(
                                  icon: Icons.phone_outlined,
                                  label: l10n.phone,
                                  value: orDash(user.phone),
                                ),
                                _InfoTile(
                                  icon: Icons.location_on_outlined,
                                  label: l10n.address,
                                  value: orDash(
                                    user.address.formatted.capitalize!,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                            _Section(
                              children: [
                                ListTile(
                                  leading: const _IconBadge(
                                    icon: Icons.translate_rounded,
                                  ),
                                  title: Text(l10n.language),
                                  trailing: Text(
                                    l10n.languageName,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  onTap: language.toggle,
                                ),
                                ListTile(
                                  leading: const _IconBadge(
                                    icon: Icons.history_rounded,
                                  ),
                                  title: Text(l10n.savedCarts),
                                  trailing: const Icon(
                                    Icons.chevron_right_rounded,
                                  ),
                                  onTap: () =>
                                      Get.toNamed(AppRoutes.savedCarts),
                                ),
                                ListTile(
                                  leading: const _IconBadge(
                                    icon: Icons.logout_rounded,
                                    color: AppColors.error,
                                  ),
                                  title: Text(
                                    l10n.logout,
                                    style: const TextStyle(
                                      color: AppColors.error,
                                    ),
                                  ),
                                  onTap: controller.logout,
                                ),
                              ],
                            ),
                          ]
                          .animate(interval: 80.ms)
                          .fadeIn(duration: 350.ms)
                          .slideY(begin: 0.1),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.initials,
    required this.name,
    required this.username,
  });

  final String initials;
  final String name;
  final String username;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 32.h),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.r)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.5),
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: 44.r,
                backgroundColor: Colors.white,
                child: CustomText(
                  text: initials,
                  fontSize: 30.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
            SizedBox(height: 12.h),
            CustomText(
              text: name,
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
            CustomText(
              text: '@$username',
              fontSize: 14.sp,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppColors.card(),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) Divider(indent: 68.w),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _IconBadge(icon: icon),
      title: Text(
        label,
        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
      ),
      subtitle: Text(
        value,
        style: TextStyle(
          fontSize: 15.sp,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({required this.icon, this.color = AppColors.secondary});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38.w,
      height: 38.w,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}
