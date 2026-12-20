import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/core/widgets/rating_stars.dart';

import '../controller/reviews_controller.dart';

class ReviewsView extends StatelessWidget {
  const ReviewsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReviewsController>(
      builder: (controller) {
        return RefreshIndicator(
          onRefresh: controller.fetchReviews,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              DashboardSectionHeader(
                title: ManagerStrings.patientReviews,
                subtitle: ManagerStrings.averageRating,
                trailing: IconButton(
                  onPressed: controller.fetchReviews,
                  icon: Icon(ManagerIcons.refresh),
                  color: ManagerColors.mintPrimary,
                ),
              ),
              SizedBox(height: ManagerHeight.h20),
              GlassCard(
                child: Row(
                  children: [
                    Icon(
                      ManagerIcons.star,
                      color: ManagerColors.yellow,
                      size: ManagerFontSize.s30,
                    ),
                    SizedBox(width: ManagerWidth.w12),
                    Text(
                      controller.averageRating.toStringAsFixed(1),
                      style: getBoldTextStyle(
                        fontSize: ManagerFontSize.s30,
                        color: ManagerColors.mintInk,
                      ),
                    ),
                    SizedBox(width: ManagerWidth.w8),
                    Text(
                      '${controller.reviews.length} ${ManagerStrings.totalReviews}',
                      style: getRegularTextStyle(
                        fontSize: ManagerFontSize.s13,
                        color: ManagerColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ManagerHeight.h20),
              if (controller.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (controller.reviews.isEmpty)
                GlassCard(
                  child: Center(
                    child: Text(
                      ManagerStrings.noReviewsYet,
                      style: getRegularTextStyle(
                        fontSize: ManagerFontSize.s16,
                        color: ManagerColors.mutedText,
                      ),
                    ),
                  ),
                )
              else
                ...controller.reviews.map(
                  (review) => Padding(
                    padding: EdgeInsets.only(bottom: ManagerHeight.h12),
                    child: GlassCard(
                      padding: EdgeInsets.all(ManagerHeight.h16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: ManagerColors.mintMist,
                                child: Icon(
                                  ManagerIcons.person,
                                  color: ManagerColors.mintPrimary,
                                ),
                              ),
                              SizedBox(width: ManagerWidth.w12),
                              Expanded(
                                child: Text(
                                  controller.patientNameFor(review).isEmpty
                                      ? ManagerStrings.patientName
                                      : controller.patientNameFor(review),
                                  style: getBoldTextStyle(
                                    fontSize: ManagerFontSize.s16,
                                    color: ManagerColors.mintInk,
                                  ),
                                ),
                              ),
                              RatingStars(rating: review.rating),
                            ],
                          ),
                          SizedBox(height: ManagerHeight.h12),
                          Text(
                            review.displayComment,
                            style: getRegularTextStyle(
                              fontSize: ManagerFontSize.s14,
                              color: ManagerColors.mintText,
                            ),
                          ),
                          SizedBox(height: ManagerHeight.h8),
                          Text(
                            '${ManagerStrings.reviewedOn} ${DateFormat('dd MMM yyyy').format(review.createdAt.toLocal())}',
                            style: getRegularTextStyle(
                              fontSize: ManagerFontSize.s12,
                              color: ManagerColors.mutedText,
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
      },
    );
  }
}
