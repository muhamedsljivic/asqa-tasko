import 'package:task_management_app/model/project_model/project_model.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/task_dash_board.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:intl/intl.dart';

// Mapa za status
const Map<String, String> statusMap = {
  'in_progress': 'In Progress',
  'starting': 'Starting',
  'completed': 'Completed',
  'blocked': 'Blocked',
  'defferred': 'Defferred',
  'paused': 'Paused',
  'in_review': 'In Review',
  'backlog': 'Backlog',
  're_open': 'Re-Open',
  'done': 'Done',
  'failed': 'Failed',
  'open': 'Open',
  'closed': 'Closed',
  'postponed': 'Postponed',
};

const Map<String, double> statusProgressMap = {
  'starting': 0.0,
  'in_progress': 0.25,
  'completed': 1.0,
  // Dodajte ostale statuse po potrebi
};

// ignore: must_be_immutable
class TasKWidget extends StatelessWidget {
  final ProjectModel project;

  TasKWidget({
    Key? key,
    required this.project,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      height: 110,
      child: Card(
        shape: RadiusHandler.roundedRadius10,
        margin: EdgeInsets.zero,
        color: kPrimaryColor,
        elevation: 10,
        shadowColor: kBlackColor.withOpacity(0.2),
        child: InkWell(
          onTap: () => {
            print(project.ownerID),
            Get.to(
              () => TaskDashBoard(
                id: project.id,
                projectTitle: project.projectName,
                projectDesc: project.projectDesc,
                projectStatus: project.statuses,
                urgentProject: project.statuses == 'starting',
                indicatorProgress: project.indicatorProgress,
                assignees: project.assignees,
                ownerID: project.ownerID,
              ),
            ),
          },
          splashColor: kBlackColor.withOpacity(0.02),
          highlightColor: kBlackColor.withOpacity(0.02),
          borderRadius: RadiusHandler.radius10,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: project.projectName,
                      weight: FontWeight.w500,
                      color: kBlackColor2,
                    ),
                    Container(
                      height: 22,
                      width: 65,
                      decoration: BoxDecoration(
                        color: project.statuses == 'urgent'
                            ? kRedColor.withOpacity(0.1)
                            : kSecondaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: MyText(
                          text: project.statuses == 'urgent'
                              ? 'Urgent'
                              : statusMap[project.statuses] ?? project.statuses,
                          size: 10,
                          color: project.statuses == 'urgent'
                              ? kRedColor
                              : kSecondaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText(
                      text: 'Progress',
                      size: 12,
                      color: kBlackColor,
                    ),
                    MyText(
                      text:
                          '${getProgress(project.indicatorProgress)}% complete',
                      size: 12,
                      color: getProgressBarColor(project.indicatorProgress),
                    ),
                  ],
                ),
                LinearPercentIndicator(
                  lineHeight: 7,
                  percent: project.indicatorProgress,
                  alignment: MainAxisAlignment.center,
                  padding: EdgeInsets.zero,
                  barRadius: const Radius.circular(50),
                  widgetIndicator: Card(
                    shape: RadiusHandler.roundedRadius100,
                    margin: const EdgeInsets.only(bottom: 0),
                    color: kPrimaryColor,
                    elevation: 4,
                    shadowColor: kBlackColor.withOpacity(0.3),
                    child: Container(
                      width: 13,
                      height: 13,
                      decoration: BoxDecoration(
                        color: getProgressBarColor(project.indicatorProgress),
                        border: Border.all(
                          width: 2.0,
                          color: kPrimaryColor,
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                  backgroundColor: const Color(0xffF4F4FF),
                  progressColor: getProgressBarColor(project.indicatorProgress),
                ),
                Row(
                  children: [
                    Wrap(
                      spacing: 10.0,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Image.asset(
                          kClockLight,
                          height: 15,
                        ),
                        Text(
                          project.indicatorProgress == 1.0
                              ? getDaysAgo(project.createdAt)
                              : formatDate(project.createdAt),
                          style: TextStyle(
                            fontSize: 10,
                            fontStyle: FontStyle.italic,
                            color: project.statuses == 'in_progress'
                                ? kRedColor
                                : kPurpleColor,
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          MyText(
                            text:
                                '${project.userCount} users on project', // Koristi userCount
                            size: 10,
                            color: kPurpleColor,
                          ),
                          const SizedBox(width: 5),
                          Image.asset(
                            kPersonsIcon,
                            height: 11,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? getProgress(double indicatorProgress) {
    int currentProgress = (indicatorProgress * 100).toInt();
    return currentProgress.toString();
  }

  Color? getProgressBarColor(double indicatorProgress) {
    if (indicatorProgress < 0.5) {
      return kRedColor;
    } else if (indicatorProgress < 1.0) {
      return kYellowColor;
    } else {
      return kGreenColor;
    }
  }

  String getDaysAgo(DateTime? createdAt) {
    if (createdAt == null) return '';
    final now = DateTime.now();
    final difference = now.difference(createdAt).inDays;
    return '$difference days ago';
  }

  String formatDate(DateTime? date) {
    if (date == null) return '';
    final DateFormat formatter = DateFormat('dd.MM.yyyy');
    return formatter.format(date);
  }
}
