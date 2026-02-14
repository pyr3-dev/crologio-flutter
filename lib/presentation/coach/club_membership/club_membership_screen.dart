import 'package:crologio/export.dart';
import 'package:intl/intl.dart';
import 'club_card.dart';

class ClubMembershipScreen extends StatelessWidget {
  const ClubMembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final validThru =
        '${now.month.toString().padLeft(2, '0')}/${now.year.toString().substring(2)}';
    final expiryDate = DateFormat('M/d/y').format(now);

    return AppBaseScreen(
      drawer: const CoachDrawer(),
      appBar: const GlobalAppbar(title: 'Club Membership'),
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Insets.i24,
          vertical: Insets.i32,
        ),
        child: Column(
          children: [
            // Header icon + label
            Container(
              width: 160,
              decoration: BoxDecoration(
                color: CrologioTheme.purple100,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.r12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.star_border_rounded,
                    color: CrologioTheme.purple700,
                    size: 20,
                  ),
                  SizedBox(width: Insets.i6),
                  Text(
                    'Membership',
                    style: GoogleFonts.roboto(
                      fontSize: FontSizes.f14,
                      fontWeight: FontWeight.w600,
                      color: CrologioTheme.purple700,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: Insets.i12),

            // Title
            Text(
              'Your Club Card',
              style: GoogleFonts.roboto(
                fontSize: FontSizes.f30,
                fontWeight: FontWeight.w800,
                color: CrologioTheme.onSurfaceColor,
              ),
            ),

            SizedBox(height: Insets.i8),

            // Subtitle
            Text(
              'Unlock exclusive benefits and enjoy premium access to\nall club facilities',
              textAlign: TextAlign.center,
              style: GoogleFonts.roboto(
                fontSize: FontSizes.f14,
                fontWeight: FontWeight.w400,
                color: CrologioTheme.onSurfaceVariantColor,
                height: 1.5,
              ),
            ),

            SizedBox(height: Insets.i45),

            // Club Card
            ClubCard(
              clubName: 'Tennis Club',
              memberName: 'Member',
              validThru: validThru,
              membershipType: 'STANDARD',
              isActive: true,
              expiryDate: expiryDate,
            ),

            SizedBox(height: Insets.i45),

            // --- Your Member Benefits ---
            Text(
              'Your Member Benefits',
              style: GoogleFonts.roboto(
                fontSize: FontSizes.f22,
                fontWeight: FontWeight.w800,
                color: CrologioTheme.onSurfaceColor,
              ),
            ),

            SizedBox(height: Insets.i20),

            _BenefitCard(
              icon: Icons.wb_sunny_outlined,
              title: 'Free Summer Bookings',
              description: 'Book tennis courts for free during summer season',
              isPopular: true,
            ),
            SizedBox(height: Insets.i12),
            _BenefitCard(
              icon: Icons.ac_unit_rounded,
              title: 'Winter Discounts',
              description: 'Up to 40% off on all court bookings in winter',
              isPopular: true,
            ),
            SizedBox(height: Insets.i12),
            _BenefitCard(
              icon: Icons.calendar_today_outlined,
              title: 'Priority Reservations',
              description: 'Get first access to peak-hour slots',
            ),
            SizedBox(height: Insets.i12),
            _BenefitCard(
              icon: Icons.emoji_events_outlined,
              title: 'Tournament Entry',
              description: 'Free entry to club tournaments & events',
            ),
            SizedBox(height: Insets.i12),
            _BenefitCard(
              icon: Icons.group_outlined,
              title: 'Guest Passes',
              description: '2 free guest passes per month',
            ),
            SizedBox(height: Insets.i12),
            _BenefitCard(
              icon: Icons.percent_rounded,
              title: 'Pro Shop Discounts',
              description: '15% off all equipment & apparel',
            ),

            SizedBox(height: Insets.i32),

            // Help text
            Text(
              'Need help? Contact us at support@tennisclub.com',
              style: GoogleFonts.roboto(
                fontSize: FontSizes.f13,
                fontWeight: FontWeight.w400,
                color: CrologioTheme.onSurfaceVariantColor,
              ),
            ),

            SizedBox(height: Insets.i16),

            // Manage Membership button
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: CrologioTheme.onSurfaceColor.withValues(alpha: 0.2),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r25),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: Insets.i32,
                  vertical: Insets.i12,
                ),
              ),
              child: Text(
                'Manage Membership',
                style: GoogleFonts.roboto(
                  fontSize: FontSizes.f14,
                  fontWeight: FontWeight.w600,
                  color: CrologioTheme.onSurfaceColor,
                ),
              ),
            ),

            SizedBox(height: Insets.i32),
          ],
        ),
      ),
    );
  }
}

class _BenefitCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isPopular;

  const _BenefitCard({
    required this.icon,
    required this.title,
    required this.description,
    this.isPopular = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(Insets.i16),
      decoration: BoxDecoration(
        color: isPopular ? CrologioTheme.purple50 : Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(
          color: isPopular
              ? CrologioTheme.purple200
              : CrologioTheme.outlineVariantColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon circle
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isPopular
                      ? null
                      : CrologioTheme.outlineColor.withValues(alpha: 0.15),
                  gradient: isPopular
                      ? const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            CrologioTheme.purple400,
                            CrologioTheme.purple700,
                          ],
                        )
                      : null,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: isPopular
                      ? Colors.white
                      : CrologioTheme.onSurfaceVariantColor,
                ),
              ),
              const Spacer(),
              if (isPopular)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Insets.i10,
                    vertical: Insets.i4,
                  ),
                  decoration: BoxDecoration(
                    color: CrologioTheme.purple100,
                    borderRadius: BorderRadius.circular(AppRadius.r6),
                  ),
                  child: Text(
                    'POPULAR',
                    style: GoogleFonts.roboto(
                      fontSize: FontSizes.f11,
                      fontWeight: FontWeight.w700,
                      color: CrologioTheme.purple700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: Insets.i12),
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: FontSizes.f16,
              fontWeight: FontWeight.w700,
              color: CrologioTheme.onSurfaceColor,
            ),
          ),
          SizedBox(height: Insets.i4),
          Text(
            description,
            style: GoogleFonts.roboto(
              fontSize: FontSizes.f13,
              fontWeight: FontWeight.w400,
              color: CrologioTheme.onSurfaceVariantColor,
            ),
          ),
        ],
      ),
    );
  }
}
