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
                comments
                    .map((comment) => CommentsCards(comment: comment))
                    .toList(),
              ),
            ),
          ],
        ),
        SendField(
          hintText: 'type here...',
        ),
      ],
    );
  }
}

class CommentsCards extends StatelessWidget {
  final CommentModel comment;

  const CommentsCards({Key? key, required this.comment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(comment);
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          ListTile(
            // leading: ClipRRect(
            //   borderRadius: RadiusHandler.radius100,
            //   child: Image.asset(
            //     comment.profileImage,
            //     height: 40,
            //     width: 40,
            //     fit: BoxFit.cover,
            //   ),
            // ),
            title: MyText(
              text: comment.user!.name,
              weight: FontWeight.w500,
            ),
            // subtitle: MyText(
            //   text: comment.status,
            //   color: kDarkPurpleColor,
            //   size: 10,
            // ),
            // trailing: MyText(
            //   text: comment.time,
            //   size: 10,
            // ),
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
                    // comment.haveMedia
                    //     ? SizedBox(
                    //         height: 65,
                    //         child: ListView.separated(
                    //           padding: const EdgeInsets.only(right: 15),
                    //           separatorBuilder: (context, index) => const SizedBox(width: 3),
                    //           itemCount: comment.mediaImages.length,
                    //           shrinkWrap: true,
                    //           scrollDirection: Axis.horizontal,
                    //           physics: const BouncingScrollPhysics(),
                    //           itemBuilder: (context, index) {
                    //             return Image.asset(
                    //               comment.mediaImages[index],
                    //               height: 65,
                    //               width: 65,
                    //               fit: BoxFit.cover,
                    //             );
                    //           },
                    //         ),
                    //       )
                    // : const SizedBox(),
                    MyText(
                      paddingTop: 10,
                      paddingBottom: 15,
                      paddingRight: 15,
                      text: comment.content,
                      size: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // comment.haveReplies
                        //     ? Row(
                        //         crossAxisAlignment: CrossAxisAlignment.center,
                        //         children: [
                        //           Stack(
                        //             clipBehavior: Clip.none,
                        //             children: [
                        //               replyingPersons(
                        //                   comment.peopleWhoReply[0]),
                        //               Positioned(
                        //                 left: 15,
                        //                 child: replyingPersons(
                        //                     comment.peopleWhoReply[1]),
                        //               ),
                        //               Positioned(
                        //                 left: 30,
                        //                 child: replyingPersons(
                        //                     comment.peopleWhoReply[2]),
                        //               ),
                        //             ],
                        //           ),
                        //           MyText(
                        //             text: '${comment.totalReplies} replies',
                        //             paddingLeft: 35,
                        //             size: 10,
                        //             color: kDarkPurpleColor,
                        //           ),
                        //         ],
                        //       )
                        //     :
                        MyText(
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

  Widget replyingPersons(String img) {
    return Container(
      padding: const EdgeInsets.all(2.0),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: RadiusHandler.radius100,
      ),
      child: ClipRRect(
        borderRadius: RadiusHandler.radius100,
        child: Image.asset(
          img,
          height: 20,
          width: 20,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
