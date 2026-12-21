import 'package:flutter/material.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_font_size.dart';
import '../resources/manager_status.dart';
import '../resources/manager_width.dart';

class RatingStars extends StatelessWidget {
  final int rating;
  final bool showValue;

  const RatingStars({
    super.key,
    required this.rating,
    this.showValue = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = ManagerStatus.firstStarIndex;
            index < ManagerStatus.maxRating;
            index++)
          Icon(
            index < rating ? Icons.star_rounded : Icons.star_border_rounded,
            color: index < rating
                ? ManagerColors.yellow
                : ManagerColors.mintDisabled,
            size: ManagerFontSize.s20,
          ),
        if (showValue) ...[
          SizedBox(width: ManagerWidth.w4),
          Text(
            '$rating/${ManagerStatus.maxRating}',
            style: TextStyle(
              color: ManagerColors.mintText,
              fontSize: ManagerFontSize.s13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }
}
