import 'package:flutter/material.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/model/task_model/task_model.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/send_fields.dart';

class Comments extends StatelessWidget {
  final List<CommentModel> comments;

  const Comments({Key? key, required this.comments}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 40,
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                comments.map((comment) => CommentsCards(
                  profileImage: 'assets/images/dummy_chat/halil.jpg', 
                  name: comment.user?.name ?? 'Unknown',
                  status: comment.user != null ? 'User' : 'Unassigned', 
                  time: comment.createdAt.toString(),
                  haveMedia: false,
                  comment: comment.content,
                  haveReplies: false,
                )).toList(),
              ),
            )
          ],
        ),
        // SendField(
        //   hintText: 'type here...',
        // ),
      ],
    );
  }
}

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

  String? profileImage, name, status, comment, time;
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
              child: Image.asset(
                '$profileImage',
                height: 40,
                width: 40,
                fit: BoxFit.cover,
              ),
            ),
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
              text: '$time',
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        haveReplies!
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      replyingPersons(
                                        peopleWhoReply![0],
                                      ),
                                      Positioned(
                                        left: 15,
                                        child: replyingPersons(
                                          peopleWhoReply![1],
                                        ),
                                      ),
                                      Positioned(
                                        left: 30,
                                        child: replyingPersons(
                                          peopleWhoReply![2],
                                        ),
                                      ),
                                    ],
                                  ),
                                  MyText(
                                    text: '$totalReplies replies',
                                    paddingLeft: 35,
                                    size: 10,
                                    color: kDarkPurpleColor,
                                  ),
                                ],
                              )
                            : MyText(
                                text: 'No replies',
                                size: 10,
                                color: kDarkPurpleColor,
                              ),
                        GestureDetector(
                          onTap: () {},
                          child: MyText(
                            text: 'Reply',
                            paddingRight: 15,
                            size: 12,
                            weight: FontWeight.w500,
                            color: kSecondaryColor,
                          ),
                        )
                      ],
                    ),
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
}
