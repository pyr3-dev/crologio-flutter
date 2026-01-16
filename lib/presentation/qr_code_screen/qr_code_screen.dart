import 'package:crologio/presentation/coach/coach_drawer/coach_drawer.dart';
import 'package:crologio/presentation/qr_code_screen/qr_code_controller.dart';
import 'package:crologio/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QrCodeScreen extends GetView<QrCodeController> {
  const QrCodeScreen({super.key});

  void onGenerate() => controller.onGenerate();
  void onShare() => controller.onShare();

  @override
  Widget build(BuildContext context) {
    // Agar binding use kar rahe ho toh ye hata do
    Get.put(QrCodeController());

    return Scaffold(
      drawer: const CoachDrawer(),

      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F4C66),
        elevation: 0,

        title: Text(
          'Invite Students',
          style: context.textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTapDown: (details) {
                // controller.openProfileMenu(details.globalPosition);
              },
              child: Stack(
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                  Text("1"),
                  // Positioned(
                  //   right: 0,
                  //   top: 0,
                  //   child: Obx(() {
                  //     if (controller.notificationCount.value == 0) {
                  //       return const SizedBox();
                  //     }
                  //     return Container(
                  //       padding: const EdgeInsets.all(4),
                  //       decoration: const BoxDecoration(
                  //         color: Colors.red,
                  //         shape: BoxShape.circle,
                  //       ),
                  //       child: Text(
                  //         controller.notificationCount.value.toString(),
                  //         style: const TextStyle(
                  //           color: Colors.white,
                  //           fontSize: 10,
                  //         ),
                  //       ),
                  //     );
                  //   }),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
      // backgroundColor: const Color(0xFFF4F6FA),
      body: SafeArea(
        child: Column(
          children: [
            // _topHeader(),
            const SizedBox(height: 28),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _qrCardStaticImage(context),
                    const SizedBox(height: 22),
                    _buttonsRow(context),
                    const SizedBox(height: 22),
                    _howItWorks(context),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- QR CARD (STATIC IMAGE) ----------------
  Widget _qrCardStaticImage(BuildContext context) {
    return Container(
      height: 380,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 14,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                "assets/images/qr_code.png", // ✅ YOUR STATIC IMAGE
                height: 240,
                width: 240,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            "lifetime no confirm",
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "SCAN ME",
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- BUTTONS ----------------
  Widget _buttonsRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: onGenerate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF52B1FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Generate",
                      style: context.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    // SizedBox(width: 8),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: onShare,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF152FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/Share.png",
                      height: 28,
                      width: 28,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Share",
                      style: context.textTheme.titleLarge?.copyWith(
                        color: Colors.black,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- HOW IT WORKS ----------------
  Widget _howItWorks(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "How it works:",
            style: context.textTheme.titleLarge?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            "1. Student will scan the qr code",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
          SizedBox(height: 6),
          Text(
            "2. The student will register using their email",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
          SizedBox(height: 6),
          Text(
            "3. The student is connected to the coach",
            style: context.textTheme.bodyLarge?.copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }
}
