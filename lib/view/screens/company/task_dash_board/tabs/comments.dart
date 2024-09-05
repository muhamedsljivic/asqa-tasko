import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';

// ignore: must_be_immutable
class CommentsCards extends StatelessWidget {
  CommentsCards({
    Key? key,
    this.profileImage,
    this.name,
    this.status,
    this.comment,
    this.time,
    this.haveReplies = false,
    this.totalReplies,
    this.haveMedia = false,
    this.mediaImages,
    this.peopleWhoReply,
  }) : super(key: key);

  String? profileImage, name, status, comment;
  DateTime? time;
  bool? haveMedia, haveReplies;
  int? totalReplies;
  final List<String>? mediaImages;
  final List<String>? peopleWhoReply;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          ListTile(
            leading: ClipRRect(
                borderRadius: RadiusHandler.radius100,
                child: Image.network(
                  'https://app.asqa-tasko.com/${profileImage}',
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/images/user.png',
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                    );
                  },
                )),
            title: MyText(
              text: '$name',
              weight: FontWeight.w500,
            ),
            subtitle: MyText(
              text: '$status',
              color: kDarkPurpleColor,
              size: 10,
            ),
            trailing: MyText(
              text: '${formatDate(time)}',
              size: 10,
            ),
          ),
          Row(
            children: [
              Container(
                width: 73,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    haveMedia!
                        ? SizedBox(
                            height: 65,
                            child: ListView.separated(
                              padding: const EdgeInsets.only(right: 15),
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                width: 3,
                              ),
                              itemCount: mediaImages!.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Image.asset(
                                  mediaImages![index],
                                  height: 65,
                                  width: 65,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          )
                        : const SizedBox(),
                    MyText(
                      paddingTop: 10,
                      paddingBottom: 15,
                      paddingRight: 15,
                      text: '$comment',
                      size: 12,
                    ),
                    // Removed reply area for brevity
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget replyingPersons(String? img) {
    return Container(
      padding: const EdgeInsets.all(2.0),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: RadiusHandler.radius100,
      ),
      child: ClipRRect(
        borderRadius: RadiusHandler.radius100,
        child: Image.asset(
          '$img',
          height: 20,
          width: 20,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  String formatDate(DateTime? date) {
    if (date == null) return '';
    final DateFormat formatter =
        DateFormat('dd.MM.yyyy HH:mm'); // Updated pattern
    return formatter.format(date);
  }
}
