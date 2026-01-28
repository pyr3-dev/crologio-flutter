// ignore_for_file: unused_element, unused_element_parameter

import 'package:crologio/export.dart';
import 'package:crologio/presentation/coach/invoice_detail/invoice_detail_controller.dart';

class InvoiceDetailScreen extends GetView<InvoiceDetailController> {
  const InvoiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(InvoiceDetailController());
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            _topHeader(context),
            const SizedBox(height: 16),
            Expanded(child: _invoiceCard(context)),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(context),
    );
  }

  // ---------------- TOP HEADER ----------------
  Widget _topHeader(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF1F4866),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.menu, color: Colors.white),
              const SizedBox(width: 14),
              Text(
                "Clubs",
                style: context.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),

              // profile avatar + badge
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 23,

                    child: const Icon(Icons.person_add_alt_1),
                  ),
                  Positioned(
                    right: -3,
                    bottom: -3,
                    child: Container(
                      height: 20,
                      width: 20,
                      // padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        "1",
                        textAlign: TextAlign.center,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                "Joshua Justo",
                style: context.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Transform.scale(
                  scaleY: .8, // ✅ thickness kam (0.3 - 0.8 try karo)
                  child: Image.asset(
                    "assets/images/Arrow.png",
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                  ),
                ),
              ),

              const SizedBox(width: 20),

              Text(
                "Student Man",
                style: context.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Dec 20, 2025",
                style: context.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  // fontSize: 16,
                  // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
              const SizedBox(width: 24),
              Text(
                "10:00 - 12:00",
                style: context.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  // fontSize: 16,
                  // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- CARD ----------------

  Widget _invoiceCard(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- TOP ROW (COACH + INVOICE RIGHT) ----------------
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Coach Profile
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 46,
                      backgroundImage: const AssetImage(
                        "assets/images/person.png",
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Joshua Justo",
                      style: context.textTheme.labelLarge?.copyWith(
                        color: Colors.black,

                        // fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),

                    _tag(context, "coach", const Color(0xFFFFD977)),
                    const SizedBox(height: 10),
                    _greyText(context, "jjustoe04@gmail.com"),
                    const SizedBox(height: 6),
                    _greyText(context, "12 A\nwo10 bul"),
                  ],
                ),

                const SizedBox(width: 12),

                // Right side invoice block
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "INVOICE",
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: Colors.black,

                          // fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        // style: TextStyle(
                        //   fontSize: 30,
                        //   fontWeight: FontWeight.w900,
                        //   letterSpacing: 0.5,
                        // ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Invoice ID: #CEB61847",
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Colors.black.withValues(alpha: 0.45),
                        ),
                      ),

                      const SizedBox(height: 22),

                      Text(
                        "Amount",
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 32,
                            width: 32,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              "€",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            "30",
                            style: context.textTheme.headlineSmall?.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      _infoRow(
                        context,
                        "assets/images/Calendar.png",
                        "Dec 20, 2025",
                      ),
                      const SizedBox(height: 10),
                      _infoRow(
                        context,
                        "assets/images/squareClock.png",
                        "10:00 - 12:00",
                      ),

                      const SizedBox(height: 14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Image.asset(
                            "assets/images/ConnectionStatusOn.png",
                            height: 18,
                            width: 18,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Sent",

                            style: context.textTheme.labelSmall?.copyWith(
                              color: Color(0xFF5664FF),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ---------------- BILLED TO ----------------
            Text(
              "Billed to",
              style: context.textTheme.headlineMedium?.copyWith(),
            ),
            const SizedBox(height: 14),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left student profile
                Expanded(
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 60),
                      CircleAvatar(
                        radius: 46,
                        backgroundImage: const AssetImage(
                          "assets/images/sec_person.png",
                        ),
                      ),
                      // const SizedBox(height: 12),
                      // Text(
                      //   "Student Man",
                      //   style: context.textTheme.labelLarge?.copyWith(
                      //     fontWeight: FontWeight.w500,
                      //   ),
                      // ),
                      // const SizedBox(height: 6),
                      // _tag(context, "student", const Color(0xFF88F58A)),
                      // const SizedBox(height: 10),
                      // _greyText(context, "jjustoe04@gmail.com"),
                      // const SizedBox(height: 6),
                      // _greyText(context, "12 A\nwo10 bul"),
                    ],
                  ),
                ),

                const SizedBox(width: 14),

                // Right breakdown box
                Container(
                  width: 175,
                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 10,
                    bottom: 10,
                  ),

                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F3F3),
                          // borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          "Breakdown",
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Stack(
                        children: [
                          Column(
                            children: [
                              _breakRow(context, "Session Fee", "€25.21"),
                              const SizedBox(height: 12),
                              _breakRow(context, "Tax", "€4.79"),
                              const SizedBox(height: 12),
                              _breakRow(context, "Total", "€30.00", bold: true),
                            ],
                          ),
                          Positioned(
                            top: 2,
                            bottom: 2,
                            right: 60, // ✅ value ke left me line
                            child: Container(
                              width: 1,
                              color: Colors.black.withValues(alpha: 0.35),
                            ),
                          ),
                        ],
                      ),

                      // Divider(thickness: 1, color: Colors.black),
                      // Container(
                      //   height: 1,
                      //   width: double.infinity,
                      //   color: Colors.black.withValues(alpha: 0.12),
                      // ),
                      // const SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),

            // const SizedBox(height: 34),

            // ---------------- LOGO SECTION ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      "Student Man",
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _tag(context, "student", const Color(0xFF88F58A)),
                    const SizedBox(height: 10),
                    _greyText(context, "jjustoe04@gmail.com"),
                    const SizedBox(height: 6),
                    _greyText(context, "12 A\nwo10 bul"),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text(
                          "Logo",
                          style: context.textTheme.headlineMedium?.copyWith(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Image.asset(
                        "assets/images/logo.png",
                        height: 52,
                        width: 52,
                      ),

                      const SizedBox(height: 10),
                      InkWell(
                        onTap: controller.onChangeLogo,
                        child: Text(
                          "Change",
                          style: context.textTheme.labelLarge?.copyWith(
                            color: Color(0xFF9F31FF),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  // ---------------- BOTTOM BAR ----------------
  Widget _bottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 40),
      decoration: const BoxDecoration(
        color: Color(0xFF104B6B),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _bottomButton(
            // icon: Icons.credit_card,
            assetPath: "assets/images/MagneticCard.png",
            label: "Mark as paid",
            bg: const Color(0xFF52FF94),
            onTap: controller.onMarkPaid,
            context: context,
          ),
          const SizedBox(width: 14),
          _bottomButton(
            context: context,
            assetPath: "assets/images/Email.png",
            // icon: Icons.mail_outline_rounded,
            label: "Notify",
            bg: const Color(0xFFE5FF52),
            onTap: controller.onNotify,
          ),
        ],
      ),
    );
  }

  // ---------------- HELPERS (Same class me) ----------------

  Widget _circleAvatar({double size = 84}) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: const Color(0xFFE9E9E9),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Icon(Icons.person, size: 44),
    );
  }

  Widget _tag(BuildContext context, String text, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w500,

          // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _greyText(BuildContext context, String text, {bool bold = false}) {
    return Text(
      text,
      style: context.textTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w500,
        color: Colors.black.withValues(alpha: 0.45),

        // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
      ),
      // style: TextStyle(
      //   fontSize: 12,
      //   height: 1.3,
      //   fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
      //   color: Colors.black.withValues(alpha: 0.45),
      // ),
    );
  }

  Widget _infoRow(BuildContext context, String imagee, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(imagee, height: 18, width: 18),
        const SizedBox(width: 8),
        Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            color: Colors.black.withValues(alpha: 0.45),

            // fontWeight: active ? FontWeight.w800 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _breakRow(
    BuildContext context,
    String label,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),

          Text(value, style: context.textTheme.bodyMedium?.copyWith()),
        ],
      ),
    );
  }

  Widget _bottomButton({
    required BuildContext context,
    required String assetPath,
    required String label,
    required Color bg,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 42,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(assetPath, height: 16, width: 16),
            const SizedBox(width: 10),
            Text(
              label,
              style: context.textTheme.labelLarge?.copyWith(
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
