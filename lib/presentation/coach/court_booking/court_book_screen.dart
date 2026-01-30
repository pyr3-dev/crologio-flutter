import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'court_book_controller.dart';

class CourtBookScreen extends GetView<CourtBookController> {
  const CourtBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Material(
        color: Colors.transparent, // ✅ important
        child: Container(
          height: MediaQuery.of(context).size.height * 0.72,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // top drag handle
              Container(
                height: 5,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              const SizedBox(height: 18),
              const Text(
                "Book Court",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "Choose a member to play with",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _playerCard(
                        context: context,
                        index: 0,
                        name: "Joshua Justo",
                        club: "Tempelhofer club",
                        time: "10:00 - 12:00",
                        rating: "98.2",
                      ),
                      _playerCard(
                        context: context,
                        index: 1,
                        name: "John Smith",
                        club: "Berlin club",
                        time: "11:00 - 01:00",
                        rating: "92.4",
                      ),
                    ],
                  ),
                ),
              ),

              Obx(() {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12, top: 8),
                  child: Text(
                    controller.isPlayerSelected
                        ? "Player Selected"
                        : "Select a Player Before booking",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }),

              _bottomButtons(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _playerCard({
    required BuildContext context,
    required int index,
    required String name,
    required String club,
    required String time,
    required String rating,
  }) {
    return Obx(() {
      final bool isSelected = controller.selectedIndex.value == index;

      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => controller.selectPlayer(index),
          borderRadius: BorderRadius.circular(22),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFDFFFCF) : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                  color: Colors.black.withValues(alpha: 0.06),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: AssetImage(
                          "assets/images/sec_person.png",
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: context.textTheme.headlineMedium?.copyWith(),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/Calendar.png",
                                height: 18,
                                width: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                club,
                                style: context.textTheme.bodyLarge?.copyWith(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/squareClock.png",
                                height: 18,
                                width: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                time,
                                style: context.textTheme.bodyLarge?.copyWith(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/Euro_black.png",
                                height: 18,
                                width: 18,
                              ),

                              const SizedBox(width: 8),
                              Text(
                                rating,
                                style: context.textTheme.bodyLarge?.copyWith(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F4866),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: isSelected
                            ? _selectedChip()
                            : _selectChip(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _selectChip(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF66FF87),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Image.asset("assets/images/Select.png", height: 16, width: 16),
          SizedBox(width: 8),
          Text("Select", style: context.textTheme.labelMedium?.copyWith()),
        ],
      ),
    );
  }

  Widget _selectedChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1F4866),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Image.asset("assets/images/Select.png", height: 16, width: 16),
          SizedBox(width: 8),
          Text(
            "Selected",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _bottomButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                onPressed: controller.onCloseTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1606B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: CircleAvatar(
                  radius: 12,

                  child: Image.asset(
                    "assets/images/close.png",
                    height: 28,
                    width: 28,
                  ),
                ),
                label: Text(
                  "Close",
                  style: context.textTheme.titleLarge?.copyWith(),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: SizedBox(
              height: 54,
              child: Obx(() {
                final enabled = controller.isPlayerSelected;

                return ElevatedButton.icon(
                  onPressed: enabled ? controller.onBookTap : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: enabled
                        ? const Color(0xFF68B4FF)
                        : Colors.grey.shade400,
                    disabledBackgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.white.withValues(alpha: 0.25),
                    child: Icon(
                      Icons.check_circle,
                      size: 16,
                      color: enabled ? Colors.white : Colors.white70,
                    ),
                  ),
                  label: Text(
                    "Book",
                    style: context.textTheme.titleLarge?.copyWith(),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
