import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_radius.dart';
import 'package:tender/core/resources/manager_width.dart';

class ShimmerChatItem extends StatelessWidget {
  const ShimmerChatItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: ManagerColors.mintMist,
      highlightColor: ManagerColors.white,
      child: Row(
        children: [
          Container(
            width: ManagerHeight.h50,
            height: ManagerHeight.h50,
            decoration: const BoxDecoration(
              color: ManagerColors.white,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: ManagerWidth.w12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _bar(width: double.infinity),
                SizedBox(height: ManagerHeight.h8),
                _bar(width: ManagerWidth.w100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar({required double width}) {
    return Container(
      width: width,
      height: ManagerHeight.h12,
      decoration: BoxDecoration(
        color: ManagerColors.white,
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
      ),
    );
  }
}
