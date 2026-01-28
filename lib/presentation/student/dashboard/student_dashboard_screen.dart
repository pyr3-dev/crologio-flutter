import 'package:crologio/export.dart';
import 'package:crologio/presentation/student/drawer/student_drawer.dart';

class StudentDashboardScreen extends GetView<StudentDashboardController> {
  const StudentDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return AppBaseScreen(
      drawer: StudentDrawer(),
      padding: EdgeInsets.all(0),
      child: Obx(() {
        final user = controller.user.value;

        final avatarUrl =
            user?.profilePictureUrl != null &&
                user!.profilePictureUrl!.isNotEmpty
            ? '${AppConstants.s3AvatarUrl}${user.profilePictureUrl}'
            : null;

        return Column(
          children: [
            DashboardHeader(avatarUrl: avatarUrl),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ProfileCard(
                      name: '${user?.firstName ?? ''} ${user?.lastName ?? ''}',
                      email: user?.email ?? '',
                      role: user?.role ?? '',
                      avatarUrl: avatarUrl,
                    ),

                    const SizedBox(height: 16),

                    _DetailsCard(user: user!),

                    const SizedBox(height: 24),

                    PrimaryButton(text: 'Logout', onPressed: controller.logout),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String role;
  final String? avatarUrl;

  const _ProfileCard({
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r16),
        gradient: LinearGradient(
          colors: [
            context.themeData.colorScheme.primary,
            context.themeData.colorScheme.primary.withValues(alpha: 0.8),
          ],
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: context.themeData.colorScheme.onPrimary.withValues(
              alpha: 0.2,
            ),
            backgroundImage: avatarUrl != null
                ? NetworkImage(avatarUrl!)
                : null,
            child: avatarUrl == null
                ? Icon(
                    Icons.person,
                    size: 36,
                    color: context.themeData.colorScheme.onPrimary,
                  )
                : null,
          ),
          SizedBox(width: Insets.i16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: context.themeData.colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.themeData.colorScheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: context.themeData.colorScheme.onPrimary.withValues(
                      alpha: 0.2,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    role.toUpperCase(),
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.themeData.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  final LoginResponse user;

  const _DetailsCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r16),
        color: context.themeData.cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Account Details', style: context.textTheme.titleMedium),
          SizedBox(height: Insets.i12),

          _InfoRow('Subscription', user.subscriptionType ?? 'N/A'),
          _InfoRow('Status', user.subscriptionStatus ?? 'N/A'),
          _InfoRow('Season', user.currentSeason ?? 'N/A'),
          _InfoRow(
            'Club',
            user.clubAssignmentsAsUser.isNotEmpty
                ? user.clubAssignmentsAsUser.first.club.associationName
                : 'N/A',
          ),
          _InfoRow('Email Confirmed', user.emailConfirmed ? 'Yes' : 'No'),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(child: Text(value, style: context.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

class DashboardHeader extends StatelessWidget {
  final String? avatarUrl;

  const DashboardHeader({super.key, this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: context.themeData.colorScheme.primary, // dark blue from screenshot
      child: Row(
        children: [
          InkWell(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Icon(
              Icons.menu,
              color: context.themeData.colorScheme.onPrimary,
              size: 32,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Dashboard',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.themeData.colorScheme.onPrimary,
            ),
          ),
          const Spacer(),
          CircleAvatar(
            radius: 18,
            backgroundImage: avatarUrl != null
                ? NetworkImage(avatarUrl!)
                : null,
            child: avatarUrl == null
                ? Icon(
                    Icons.person,
                    color: context.themeData.colorScheme.onPrimary,
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
