import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tender/core/resources/manager_colors.dart';
import 'package:tender/core/resources/manager_font_size.dart';
import 'package:tender/core/resources/manager_height.dart';
import 'package:tender/core/resources/manager_icons.dart';
import 'package:tender/core/resources/manager_strings.dart';
import 'package:tender/core/resources/manager_styles.dart';
import 'package:tender/core/resources/manager_values.dart';
import 'package:tender/core/widgets/dashboard_section_header.dart';
import 'package:tender/core/widgets/glass_card.dart';
import 'package:tender/features/patients_details/presentation/controller/patients_details_controller.dart';
import 'package:tender/features/patients_details/presentation/view/widgets/patient_records_dialog.dart';

import '../../../../core/widgets/responsive.dart';

class PatientsDetailsView extends StatelessWidget {
  const PatientsDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PatientsDetailsController>(
      builder: (controller) => ListView(
        children: [
          DashboardSectionHeader(
            title: ManagerStrings.patientsDetails,
            subtitle: ManagerStrings.hereWhereAllYourPatientsDetailsWillBeDisplayed,
          ),
          SizedBox(height: ManagerHeight.h20),
          if (controller.patientsDetails.isEmpty)
            GlassCard(
              child: Center(
                child: Text(
                  ManagerStrings.hereWhereAllYourPatientsDetailsWillBeDisplayed,
                  style: getRegularTextStyle(
                    fontSize: ManagerFontSize.s16,
                    color: ManagerColors.mutedText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            Responsive(
              mobile: _buildPatientsGrid(controller, crossAxisCount: ManagerValues.gridOne),
              tablet: _buildPatientsGrid(controller, crossAxisCount: ManagerValues.gridTwo),
              desktop: _buildPatientsGrid(controller, crossAxisCount: ManagerValues.gridThree),
            ),
        ],
      ),
    );
  }

  Widget _buildPatientsGrid(PatientsDetailsController controller,
      {required int crossAxisCount}) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.patientsDetails.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: ManagerHeight.h16,
        mainAxisSpacing: ManagerHeight.h16,
        childAspectRatio: ManagerValues.patientCardAspectRatio,
      ),
      itemBuilder: (context, index) {
        final patient = controller.patientsDetails[index];
        final hasImage = patient.profileImage.isNotEmpty;
        return GlassCard(
          padding: EdgeInsets.all(ManagerHeight.h12),
          child: InkWell(
            onTap: () {
              controller.getPatientMedicalRecords(controller.patientsIds[index]);
              showDialog(
                context: context,
                builder: (_) => PatientRecordsDialog(
                  patientName: patient.fullName,
                  patientId: controller.patientsIds[index],
                ),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: ManagerValues.patientAvatarRadius,
                  backgroundColor: ManagerColors.mintMist,
                  backgroundImage:
                      hasImage ? NetworkImage(patient.profileImage) : null,
                  child: hasImage
                      ? null
                      : Icon(
                          ManagerIcons.person,
                          color: ManagerColors.mintPrimary,
                        ),
                ),
                SizedBox(height: ManagerHeight.h12),
                Text(
                  patient.fullName,
                  style: getBoldTextStyle(
                    fontSize: ManagerFontSize.s16,
                    color: ManagerColors.mintInk,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: ManagerHeight.h8),
                Text(
                  '${ManagerStrings.contactNumber}: ${patient.contactNumber}',
                  style: getMediumTextStyle(
                    fontSize: ManagerFontSize.s13,
                    color: ManagerColors.mutedText,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
