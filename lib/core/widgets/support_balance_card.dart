import 'package:flutter/material.dart';
import 'package:tender/features/appointment/domain/model/support_allocation_model.dart';

import '../resources/manager_colors.dart';
import '../resources/manager_font_size.dart';
import '../resources/manager_height.dart';
import '../resources/manager_icons.dart';
import '../resources/manager_radius.dart';
import '../resources/manager_strings.dart';
import '../resources/manager_styles.dart';
import '../resources/manager_values.dart';
import '../resources/manager_width.dart';
import 'glass_card.dart';

/// Shows exactly what support the signed-in doctor has: the funding
/// organization, the hours and the money (allocated / used / remaining).
class SupportBalanceCard extends StatelessWidget {
  final List<SupportAllocationModel> allocations;
  final SupportAllocationModel? total;
  final bool isLoading;

  const SupportBalanceCard({
    super.key,
    required this.allocations,
    required this.total,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.all(ManagerHeight.h16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                ManagerIcons.shield,
                color: ManagerColors.mintPrimary,
                size: ManagerFontSize.s20,
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: Text(
                  ManagerStrings.supportBalance,
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s16,
                    color: ManagerColors.mintInk,
                  ),
                ),
              ),
              if (!isLoading && allocations.isNotEmpty) _remainingBadge(),
            ],
          ),
          SizedBox(height: ManagerHeight.h12),
          if (isLoading)
            const LinearProgressIndicator()
          else if (allocations.isEmpty)
            Text(
              ManagerStrings.noSupportAllocation,
              style: getRegularTextStyle(
                fontSize: ManagerFontSize.s13,
                color: ManagerColors.mutedText,
              ),
            )
          else
            ...allocations.map(_buildFundTile),
        ],
      ),
    );
  }

  Widget _remainingBadge() {
    final remaining = total?.remainingHours ?? 0;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ManagerWidth.w8,
        vertical: ManagerHeight.h4,
      ),
      decoration: BoxDecoration(
        color: ManagerColors.mintMist,
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
      ),
      child: Text(
        '${ManagerStrings.remainingHours}: $remaining',
        style: getMediumTextStyle(
          fontSize: ManagerFontSize.s12,
          color: ManagerColors.mintText,
        ),
      ),
    );
  }

  Widget _buildFundTile(SupportAllocationModel allocation) {
    final name = allocation.fundName.trim();
    final sponsor = allocation.sponsor.trim();
    final currency = allocation.currency.trim();

    return Container(
      margin: EdgeInsets.only(bottom: ManagerHeight.h12),
      padding: EdgeInsets.all(ManagerHeight.h12),
      decoration: BoxDecoration(
        color: ManagerColors.mintSurface,
        borderRadius: BorderRadius.circular(ManagerRadius.r12),
        border: Border.all(color: ManagerColors.mintSoftBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                ManagerIcons.shield,
                color: ManagerColors.mintSupport,
                size: ManagerFontSize.s16,
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: Text(
                  name.isEmpty ? ManagerStrings.noFundInfo : name,
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s13,
                    color: ManagerColors.mintInk,
                  ),
                ),
              ),
            ],
          ),
          if (sponsor.isNotEmpty) ...[
            SizedBox(height: ManagerHeight.h4),
            Padding(
              padding: EdgeInsets.only(left: ManagerWidth.w20),
              child: Text(
                '${ManagerStrings.sponsor}: $sponsor',
                style: getRegularTextStyle(
                  fontSize: ManagerFontSize.s12,
                  color: ManagerColors.mutedText,
                ),
              ),
            ),
          ],
          SizedBox(height: ManagerHeight.h12),
          Row(
            children: [
              Expanded(
                child: _metric(
                  label: ManagerStrings.allocatedHours,
                  value: '${allocation.allocatedHours}',
                  color: ManagerColors.mintPrimary,
                ),
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: _metric(
                  label: ManagerStrings.usedHours,
                  value: '${allocation.usedHours}',
                  color: ManagerColors.darkOrange,
                ),
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: _metric(
                  label: ManagerStrings.remainingHours,
                  value: '${allocation.remainingHours}',
                  color: ManagerColors.greenColor,
                ),
              ),
            ],
          ),
          SizedBox(height: ManagerHeight.h8),
          Row(
            children: [
              Expanded(
                child: _metric(
                  label: ManagerStrings.allocatedAmount,
                  value: _money(allocation.allocatedAmount, currency),
                  color: ManagerColors.mintPrimary,
                ),
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: _metric(
                  label: ManagerStrings.usedAmount,
                  value: _money(allocation.usedAmount, currency),
                  color: ManagerColors.darkOrange,
                ),
              ),
              SizedBox(width: ManagerWidth.w8),
              Expanded(
                child: _metric(
                  label: ManagerStrings.remainingAmount,
                  value: _money(allocation.remainingAmount, currency),
                  color: ManagerColors.greenColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metric({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: getBoldTextStyle(
            fontSize: ManagerFontSize.s13,
            color: color,
          ),
        ),
        SizedBox(height: ManagerHeight.h2),
        Text(
          label,
          style: getRegularTextStyle(
            fontSize: ManagerFontSize.s10,
            color: ManagerColors.mutedText,
          ),
        ),
      ],
    );
  }

  String _money(double value, String currency) {
    final amount = value.toStringAsFixed(ManagerValues.amountDecimalPlaces);
    return currency.isEmpty ? amount : '$amount $currency';
  }
}
