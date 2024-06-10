import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatHead extends StatelessWidget {
  const ChatHead({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatHeadController>(
      init: ChatHeadController(),
      builder: (controller) {
        return CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: false,
              centerTitle: true,
              toolbarHeight: 80,
              leadingWidth: 75,
              pinned: true,
              // leading: currentUser(),
              title: MyText(
                size: 14,
                text: 'Connections',
                weight: FontWeight.w500,
              ),
              bottom: PreferredSize(
                preferredSize: const Size(0, 60),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    search(),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    var dummyData = controller.getDummyChats[index];
                    return ChatHeadTiles(
                      profileImage: dummyData.profileImage,
                      name: dummyData.name,
                      msg: dummyData.msg,
                      time: dummyData.time,
                      online: dummyData.online,
                      unreadMsg: dummyData.unreadMsg,
                    );
                  },
                  childCount: controller.getDummyChats.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 70,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget search() {
    return Padding(
      padding: const EdgeInsets.only(left: 30, right: 30, bottom: 15),
      child: TextFormField(
        decoration: InputDecoration(
          hintText: 'Search Connections...',
          hintStyle: const TextStyle(
            color: kLightPurpleColor2,
          ),
          prefixIcon: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                kSearchIcon,
                height: 18,
                color: kPurpleColor,
              ),
            ],
          ),
          enabledBorder: TextFieldStyling.noBorder,
          focusedBorder: TextFieldStyling.noBorder,
        ),
      ),
    );
  }

  Widget currentUser() {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: RadiusHandler.radius100,
                child: Image.asset(
                  'assets/images/dummy_chat/amer.jpg',
                  height: 40,
                  width: 40,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Align(
                  child: Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(
                      borderRadius: RadiusHandler.radius100,
                      border: Border.all(
                        color: kPrimaryColor,
                        width: 2.0,
                      ),
                      color: kOnlineGreenColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class ChatHeadTiles extends StatelessWidget {
  ChatHeadTiles({
    Key? key,
    this.profileImage,
    this.name,
    this.msg,
    this.time,
    this.unreadMsg,
    this.online,
  }) : super(key: key);

  var profileImage, name, msg, time;
  bool? online, unreadMsg;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: const Offset(2, 2),
            color: kBlackColor.withOpacity(0.05),
          ),
        ],
        borderRadius: RadiusHandler.radius10,
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: kBlackColor.withOpacity(0.02),
          highlightColor: kBlackColor.withOpacity(0.02),
        ),
        child: ListTile(
          shape: RadiusHandler.roundedRadius10,
          tileColor: kPrimaryColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          leading: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              personProfileImage(
                profileImage,
                online!,
              ),
            ],
          ),
          title: MyText(
            text: '$name',
            weight: FontWeight.w500,
            color: kBlackColor2,
            paddingBottom: 5,
            maxLines: 1,
            overFlow: TextOverflow.ellipsis,
          ),
          subtitle: MyText(
            text: '$msg',
            size: 12,
            maxLines: 1,
            overFlow: TextOverflow.ellipsis,
            color: unreadMsg == true ? kBlackColor2 : kDarkPurpleColor,
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  // Dodaj logiku za "connect" i "unconnect"
                },
                child: Text('Connect'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget personProfileImage(String profileImage, bool online) {
  return Stack(
    children: [
      Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 16,
              offset: const Offset(0, 0),
              color: kBlackColor.withOpacity(0.16),
            ),
          ],
          borderRadius: RadiusHandler.radius100,
          color: kPrimaryColor,
        ),
        child: ClipRRect(
          borderRadius: RadiusHandler.radius100,
          child: Image.asset(
            profileImage,
            height: 50,
            width: 50,
            fit: BoxFit.cover,
          ),
        ),
      ),
      Positioned(
        bottom: 3,
        right: 2,
        child: Align(
          child: Container(
            height: 12,
            width: 12,
            decoration: BoxDecoration(
              borderRadius: RadiusHandler.radius100,
              border: Border.all(
                color: kPrimaryColor,
                width: 2.0,
              ),
              color: online ? kOnlineGreenColor : kLastSeenColor,
            ),
          ),
        ),
      ),
    ],
  );
}
