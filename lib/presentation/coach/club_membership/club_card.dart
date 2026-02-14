import 'package:crologio/export.dart';

class ClubCard extends StatefulWidget {
  final String clubName;
  final String memberName;
  final String validThru;
  final String membershipType;
  final bool isActive;
  final String? expiryDate;

  const ClubCard({
    super.key,
    required this.clubName,
    required this.memberName,
    required this.validThru,
    this.membershipType = 'STANDARD',
    this.isActive = true,
    this.expiryDate,
  });

  @override
  State<ClubCard> createState() => _ClubCardState();
}

class _ClubCardState extends State<ClubCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // --- Card ---
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.r20),
              boxShadow: [
                BoxShadow(
                  color: CrologioTheme.purple700.withValues(alpha: 0.30),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
                BoxShadow(
                  color: CrologioTheme.purple900.withValues(alpha: 0.15),
                  blurRadius: 60,
                  offset: const Offset(0, 24),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.r20),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      CrologioTheme.backgroundColorDark,
                      CrologioTheme.purple950,
                      CrologioTheme.purple900,
                      CrologioTheme.purple750,
                      CrologioTheme.purple900,
                      CrologioTheme.purple950,
                      CrologioTheme.backgroundColorDark,
                    ],
                    stops: const [0.0, 0.15, 0.35, 0.5, 0.75, 0.85, 1.0],
                  ),
                ),
                child: Stack(
                  children: [
                    // Subtle radial highlight (top-right glow)
                    Positioned(
                      top: -40,
                      right: -40,
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.08),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Subtle radial highlight (bottom-left glow)
                    Positioned(
                      bottom: -60,
                      left: -30,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.05),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Card content
                    Padding(
                      padding: EdgeInsets.all(Insets.i24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Row 1: Club Membership label + Chip icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CLUB MEMBERSHIP',
                                    style: GoogleFonts.roboto(
                                      fontSize: FontSizes.f12,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  SizedBox(height: Insets.i6),
                                  Text(
                                    widget.clubName.toUpperCase(),
                                    style: GoogleFonts.roboto(
                                      fontSize: FontSizes.f20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                              // Credit-card chip
                              _buildChipIcon(),
                            ],
                          ),

                          SizedBox(height: Insets.i24),

                          // Row 2: Member
                          Text(
                            'MEMBER',
                            style: GoogleFonts.roboto(
                              fontSize: FontSizes.f11,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.65),
                              letterSpacing: 1.5,
                            ),
                          ),
                          SizedBox(height: Insets.i4),
                          Text(
                            widget.memberName.toUpperCase(),
                            style: GoogleFonts.roboto(
                              fontSize: FontSizes.f26,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 1.0,
                            ),
                          ),

                          SizedBox(height: Insets.i24),

                          // Row 3: Valid thru + Membership type badge
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'VALID THRU',
                                    style: GoogleFonts.roboto(
                                      fontSize: FontSizes.f10,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white.withValues(
                                        alpha: 0.65,
                                      ),
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  SizedBox(height: Insets.i2),
                                  Text(
                                    widget.validThru,
                                    style: GoogleFonts.roboto(
                                      fontSize: FontSizes.f18,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              _buildMembershipBadge(),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: Insets.i30),

          // --- Status row below the card ---
          if (widget.isActive)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Insets.i16,
                vertical: Insets.i8,
              ),
              decoration: BoxDecoration(
                color: CrologioTheme.successColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(AppRadius.r25),
                border: Border.all(
                  color: const Color.fromARGB(255, 176, 211, 187),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: CrologioTheme.successColor,
                    size: 20,
                  ),
                  SizedBox(width: Insets.i8),
                  Text(
                    'Active Membership',
                    style: GoogleFonts.roboto(
                      fontSize: FontSizes.f14,
                      fontWeight: FontWeight.w600,
                      color: CrologioTheme.successColor,
                    ),
                  ),
                  if (widget.expiryDate != null) ...[
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: Insets.i8),
                      child: Text(
                        '\u2022',
                        style: TextStyle(
                          color: CrologioTheme.onSurfaceVariantColor,
                          fontSize: FontSizes.f14,
                        ),
                      ),
                    ),
                    Text(
                      'Expires ${widget.expiryDate}',
                      style: GoogleFonts.roboto(
                        fontSize: FontSizes.f12,
                        fontWeight: FontWeight.w400,
                        color: CrologioTheme.successColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// Gold credit-card style chip icon.
  Widget _buildChipIcon() {
    return Container(
      width: 44,
      height: 32,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFB74D), // light amber
            Color(0xFFF59E0B), // amber
            Color(0xFFD97706), // dark amber
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF59E0B).withValues(alpha: 0.4),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Horizontal lines to mimic chip contacts
            for (int i = 0; i < 3; i++) ...[
              Container(
                height: 2,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFD97706).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              if (i < 2) const SizedBox(height: 3),
            ],
          ],
        ),
      ),
    );
  }

  /// Badge showing the membership tier (e.g. STANDARD, PREMIUM).
  Widget _buildMembershipBadge() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Insets.i12,
        vertical: Insets.i6,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.r20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shield_outlined),
          SizedBox(width: Insets.i8),
          Text(
            widget.membershipType.toUpperCase(),
            style: GoogleFonts.roboto(
              fontSize: FontSizes.f13,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}
