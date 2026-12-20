import 'package:flutter/material.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/resources/manager_width.dart';
import 'package:tender/core/widgets/glass_card.dart';

/// Reusable Storage-backed preview for a patient's support proof.
class SupportProofDialog extends StatelessWidget {
  final String proofUrl;
  final VoidCallback onCopy;

  const SupportProofDialog({
    super.key,
    required this.proofUrl,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ManagerColors.transparent,
      insetPadding: EdgeInsets.all(ManagerWidth.w15),
      child: ConstrainedBox(
        constraints:
            const BoxConstraints(maxWidth: ManagerValues.detailDialogMaxWidth),
        child: GlassCard(
          color: ManagerColors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    ManagerIcons.document,
                    color: ManagerColors.mintPrimary,
                    size: ManagerFontSize.s20,
                  ),
                  SizedBox(width: ManagerWidth.w8),
                  Expanded(
                    child: Text(
                      ManagerStrings.proofPreview,
                      style: getBoldTextStyle(
                        fontSize: ManagerFontSize.s18,
                        color: ManagerColors.mintInk,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      ManagerIcons.close,
                      color: ManagerColors.mutedText,
                    ),
                  ),
                ],
              ),
              SizedBox(height: ManagerHeight.h8),
              ConstrainedBox(
                constraints: const BoxConstraints(
                  maxHeight: ManagerValues.proofPreviewMaxHeight,
                ),
                child: proofUrl.isEmpty
                    ? _errorState()
                    : Image.network(
                        proofUrl,
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (_, __, ___) => _errorState(),
                      ),
              ),
              SizedBox(height: ManagerHeight.h8),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: onCopy,
                    icon: Icon(
                      ManagerIcons.link,
                      color: ManagerColors.mintPrimary,
                      size: ManagerFontSize.s16,
                    ),
                    label: Text(ManagerStrings.copyLink),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(ManagerStrings.close),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _errorState() {
    return Padding(
      padding: EdgeInsets.all(ManagerHeight.h16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            ManagerIcons.document,
            size: ManagerFontSize.s40,
            color: ManagerColors.mintDisabled,
          ),
          SizedBox(height: ManagerHeight.h8),
          Text(
            ManagerStrings.proofLoadError,
            style: getRegularTextStyle(
              fontSize: ManagerFontSize.s13,
              color: ManagerColors.mutedText,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: ManagerHeight.h8),
          Text(
            proofUrl,
            style: getRegularTextStyle(
              fontSize: ManagerFontSize.s12,
              color: ManagerColors.mintText,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
