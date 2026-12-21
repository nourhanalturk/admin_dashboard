import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/extensions/extensions.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_opacity.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/patients_details/presentation/controller/patients_details_controller.dart';

class PatientRecordsDialog extends StatelessWidget {
  final String patientName;
  final String patientId;

  const PatientRecordsDialog({
    super.key,
    required this.patientName,
    required this.patientId,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ManagerColors.transparent,
      child: GetBuilder<PatientsDetailsController>(
        builder: (controller) {
          final records = controller.patientMedicalRecords;
          return GlassCard(
            width: MediaQuery.of(context).size.width * ManagerOpacity.op0_6,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${ManagerStrings.medicalRecords} - $patientName',
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s18,
                    color: ManagerColors.mintInk,
                  ),
                ),
                SizedBox(height: ManagerHeight.h12),
                if (records.isEmpty)
                  Text(
                    ManagerStrings.noRecordsFound,
                    style: getMediumTextStyle(
                      fontSize: ManagerFontSize.s16,
                      color: ManagerColors.mutedText,
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: records.length,
                    separatorBuilder: (_, __) => const Divider(
                      color: ManagerColors.mintSoftBorder,
                    ),
                    itemBuilder: (context, index) {
                      final record = records[index];
                      return ListTile(
                        leading: Icon(
                          ManagerIcons.document,
                          color: ManagerColors.mintPrimary,
                        ),
                        title: Text(
                          record.diseaseName.onNull(),
                          style: getBoldTextStyle(
                            fontSize: ManagerFontSize.s15,
                            color: ManagerColors.mintInk,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(record.description.onNull()),
                            Text(
                              '${ManagerStrings.byDoctor}: ${record.doctorName.onNull()} | ${record.reportDate.onNull()}',
                            ),
                            if (record.medicineNames != null)
                              Text(
                                '${ManagerStrings.medicines}: ${record.medicineNames}',
                              ),
                          ],
                        ),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
