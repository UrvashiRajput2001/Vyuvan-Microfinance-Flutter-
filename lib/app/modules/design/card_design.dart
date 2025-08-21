// Custom Card Widget
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:vyuvan_microfinance/app/components/values/colors.dart';

import '../personal_Loan/view/personal_loan_view.dart';

class LoanCategoryCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String iconAsset;
  final String? backgroundImageAsset;
  final VoidCallback onApply;
  final VoidCallback onCardTap;
  final bool isSelected;

  const LoanCategoryCard({
    super.key,
    this.isSelected = false,
    required this.title,
    required this.iconAsset,
    required this.onApply,
    required this.onCardTap,
    this.subtitle,
    this.backgroundImageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onTap: onCardTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
        height: 140,
        child: Stack(
          children: [
            if (backgroundImageAsset != null)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    backgroundImageAsset!,
                    fit: BoxFit.fill,
                  ),
                ),
              ),

            // Foreground content
            Positioned.fill(
              child: Container(
                padding: const EdgeInsets.fromLTRB(10, 20, 10, 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const SizedBox(height: 10),
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: const Color(0x806E696F),
                                backgroundImage: AssetImage(iconAsset),
                              ),
                              const SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8,right: 4),
                            child: Text(
                              subtitle ?? '',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Apply Button with bottom margin
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        width: 110,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: onApply,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: const Text(
                            "Apply now",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class RingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    final strokeWidth = 20.0;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // Define 3 colors and angles
    final colors = [greencolor,Colors.white, Colors.black];
    final angles = [120.0, 120.0, 120.0]; // 360 total

    double startAngle = -pi / 2;

    for (int i = 0; i < 3; i++) {
      paint.color = colors[i];
      final sweepAngle = angles[i] * pi / 180;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class LoanCard extends StatelessWidget {
  final String status;
  final Color statusColor;
  final String amount;
  final String textStatus;
  final String subtitle;

  const LoanCard({
    super.key,
    required this.status,
    required this.statusColor,
    required this.amount,
    required this.textStatus,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardSecColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Status Badge - moved to the top of the Stack
            Positioned(
              top: -20,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  status,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5), // Add top padding to prevent overlap with status badge
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left icon
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: circleColor,
                    backgroundImage: AssetImage("assets/images/personal_loan.png"), // replace with your asset
                  ),
                  const SizedBox(width: 12),
                  // Text content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row title and amount
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Personal Loan",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            Text(
                              amount,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ],
                        ),
                        Divider(height: 1,color: greencolor,),
                        const SizedBox(height: 6),
                        Text(
                          textStatus,
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        Text(
                          subtitle,
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),

                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }



}