import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'club_detail_controller.dart';

class ClubDetailScreen extends GetView<ClubDetailController> {
  const ClubDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final club = controller.club;

    return Stack(
      children: [
        // ✅ Background blur
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(color: Colors.black.withValues(alpha: 0.15)),
          ),
        ),

        // ✅ BottomSheet
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 12),
                        // top handle
                        Container(
                          height: 5,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // header row
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 65,
                                backgroundImage: AssetImage(
                                  "assets/images/person.png",
                                ),
                              ),
                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      club.name,
                                      style: context.textTheme.headlineMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                            fontSize: 18,
                                          ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      club.description,
                                      style: context.textTheme.titleSmall
                                          ?.copyWith(
                                            color: Colors.grey.shade500,
                                            fontSize: 10,
                                          ),
                                    ),
                                    const SizedBox(height: 14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20.0,
                            top: 20,
                            right: 20.0,
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/images/Map.png",
                                height: 14,
                                width: 14,
                              ),
                              const SizedBox(width: 5),

                              Text(
                                "Berlin",
                                style: context.textTheme.titleSmall?.copyWith(
                                  color: Colors.grey.shade500,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20.0,
                            right: 20.0,
                          ),
                          child: Row(
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/Euro.png",
                                    height: 14,
                                    width: 14,
                                  ),
                                  const SizedBox(width: 5),

                                  Text(
                                    "100 - 200",
                                    style: context.textTheme.titleSmall
                                        ?.copyWith(
                                          color: Colors.grey.shade500,
                                          fontSize: 10,
                                        ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 8),
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/Euro.png",
                                    height: 14,
                                    width: 14,
                                  ),
                                  const SizedBox(width: 5),

                                  Text(
                                    "5 - 10 members",
                                    style: context.textTheme.titleSmall
                                        ?.copyWith(
                                          color: Colors.grey.shade500,
                                          fontSize: 10,
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Courts",
                            style: context.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontSize: 16,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 120,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: club.courts.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (_, i) {
                          return ClipRRect(
                            // borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              club.courts[i],
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    padding: EdgeInsets.only(
                      top: 12,
                      left: 26,
                      right: 26,
                      bottom: 12,
                    ),
                    color: Colors.white,
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade300,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => Get.back(),
                            child: Row(
                              mainAxisSize: MainAxisSize
                                  .min, // ✅ Row ko wrap content banaya
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/close.png",
                                  height: 28,
                                  width: 28,
                                ),
                                  SizedBox(width: 4,),
                                Text(
                                  "Close",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow.shade300,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {},
                            child: Row(
                              mainAxisSize: MainAxisSize
                                  .min, // ✅ Row ko wrap content banaya
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/Connected.png",
                                  height: 28,
                                  width: 28,
                                ),
                                SizedBox(width: 4,),
                                const Text(
                                  "Connect",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
