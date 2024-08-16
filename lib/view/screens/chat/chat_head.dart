import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:get/get.dart';

class ChatHead extends StatefulWidget {
  const ChatHead({Key? key}) : super(key: key);

  @override
  State<ChatHead> createState() => _ChatHeadState();
}

class _ChatHeadState extends State<ChatHead> {
  int _currentIndex = 0;
  final List<String> _tabs = [
    'Recommended',
    'My Connections',
  ];

  @override
  Widget build(BuildContext context) {
    final chatHeadController = Get.put(ChatHeadController());
    final ScrollController _scrollController = ScrollController();
    

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        chatHeadController.loadMoreUsers();
      }
    });

    return GetBuilder<ChatHeadController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(110), // Adjusted height
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 10),
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9.31),
                        color: kTertiaryColor,
                      ),
                      child: Row(
                        children: List.generate(
                          _tabs.length,
                          (index) {
                            return Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _currentIndex = index;
                                  });
                                },
                                child: Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: _currentIndex == index
                                        ? kButtonColorLogin
                                        : kTertiaryColor,
                                  ),
                                  child: Center(
                                    child: MyText(
                                      text: _tabs[index],
                                      size: 11.03,
                                      color: kPrimaryColor,
                                      weight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    search(),
                  ],
                ),
              ),
            ),
          ),
          body: _currentIndex == 0
              ? _buildRecommendedList(controller, _scrollController)
              : _buildConnectionsList(controller, _scrollController),
        );
      },
    );
  }

  Widget _buildRecommendedList(
      ChatHeadController controller, ScrollController scrollController) {
    return CustomScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          sliver: Obx(() {
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index >= controller.searchResults.length) {
                    return null;
                  }
                  var data = controller.searchResults[index];
                  return ChatHeadTiles(
                    name: data.name,
                    lastName: data.lastName,
                    userID: data.userID,
                    email: data.email,
                    isRecommendedList: true,
                    connectionID: data.userID,
                    profileImage: data.profileImage,
                  );
                },
                childCount: controller.searchResults.length,
              ),
            );
          }),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(
            height: 70,
          ),
        ),
      ],
    );
  }

  Widget _buildConnectionsList(
      ChatHeadController controller, ScrollController scrollController) {
    return CustomScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          sliver: Obx(() {
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index >= controller.connectionsSearch.length) {
                    return null;
                  }
                  var data = controller.connectionsSearch[index];
                  return ChatHeadTiles(
                    name: data.name,
                    lastName: '',
                    userID: data.userID,
                    email: data.email,
                    isRecommendedList: false,
                    profileImage: data.profileImage,
                    connectionID: data.connectionID,
                  );
                },
                childCount: controller.connectionsSearch.length,
              ),
            );
          }),
        ),
        SliverToBoxAdapter(
          child: Obx(() {
            return controller.isLoadingMoreConnections.value
                ? Center(child: CircularProgressIndicator())
                : SizedBox(height: 70);
          }),
        ),
      ],
    );
  }

  Widget search() {
    final controller = Get.find<ChatHeadController>();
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
        onChanged: (value) {
          if (_currentIndex == 0) {
            controller.searchChatHeads(value);
          } else if (_currentIndex == 1) {
            controller.searchChatHeadsConnections(value);
          }
        },
      ),
    );
  }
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

class ChatHeadTiles extends StatelessWidget {
  ChatHeadTiles({
    Key? key,
    this.profileImage,
    this.name,
    this.email,
    this.lastName,
    this.msg,
    this.time,
    this.unreadMsg,
    this.online,
    this.userID,
    this.connectionStatus,
    this.connectionID,
    this.isRecommendedList,
  }) : super(key: key);

  final int? connectionID;
  final String? profileImage, name, lastName, msg, time, email;
  final int? userID;
  final bool? online, unreadMsg, isRecommendedList;
  final String? connectionStatus;

  @override
  Widget build(BuildContext context) {
    final ChatHeadController chatHeadController = Get.put(ChatHeadController());
   final loginController = Get.find<LoginController>();
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: Container(),
          );
        }

        SharedPreferences prefs = snapshot.data!;
        String? currentUserIDString = prefs.getString('user_id');
        int currentUserID = int.parse(currentUserIDString ?? '');

        if (userID == currentUserID) {
          return SizedBox.shrink();
        }

        return FutureBuilder<String?>(
          future: _checkConnectionStatus(userID, chatHeadController),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: Container(),
              );
            }

            if (snapshot.data == "accepted" && isRecommendedList!) {
              return SizedBox.shrink();
            }

            String buttonText = '';
            Color buttonColor = kPrimaryColor;
            if (snapshot.data == "pending") {
              buttonText = "Pending";
              buttonColor = Colors.orange;
            } else if (snapshot.data == "connect") {
              buttonText = "Connect";
              buttonColor = Colors.blue;
            } else if (snapshot.data == 'should_confirm') {
              buttonText = "Confirm";
              buttonColor = Colors.green;
            } else if (snapshot.data == 'accepted') {
              buttonText = "Disconnect";
              buttonColor = Colors.red;
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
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
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              leading: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: RadiusHandler.radius100,
                          child: profileImage != null && profileImage!.isNotEmpty
                              ? Image.network(
                                  profileImage!,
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
                                )
                              : Image.asset(
                                  'assets/images/user.png',
                                  height: 50,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ],
                    ),



                  title: MyText(
                    text: '${name ?? ''} ${lastName ?? ''}',
                    weight: FontWeight.w500,
                    color: kBlackColor2,
                    paddingBottom: 5,
                    maxLines: 1,
                    overFlow: TextOverflow.ellipsis,
                  ),
                  subtitle: MyText(
                    text: email ?? '',
                    size: 12,
                    maxLines: 1,
                    overFlow: TextOverflow.ellipsis,
                    color: unreadMsg == true ? kBlackColor2 : kDarkPurpleColor,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: chatHeadController
                                .isCooldownActive(connectionID!)
                            ? null
                            : () async {
                                if (snapshot.data == 'connect') {
                                  await chatHeadController.sendConnection(
                                      currentUserID, userID!);
                                } else if (snapshot.data == 'pending') {
                                  var connection =
                                      chatHeadController.findConnection(
                                          connectionID!, currentUserID);
                                  if (connection != null) {
                                    int connectionDbId = connection['id'];
                                    await chatHeadController
                                        .cancelConnection(connectionDbId);
                                    chatHeadController.startCooldown(
                                        connectionDbId, Duration(minutes: 5));
                                  }
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              chatHeadController.isCooldownActive(connectionID!)
                                  ? Colors.grey
                                  : buttonColor,
                        ),
                        child: chatHeadController
                                .isCooldownActive(connectionID!)
                            ? Text(
                                "Wait ${chatHeadController.getRemainingCooldownTime(connectionID!)}s")
                            : Text(snapshot.data == 'pending'
                                ? 'Cancel Request'
                                : buttonText),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

Future<void> _showDisconnectConfirmationDialog(
    BuildContext context,
    int currentUserID,
    int userID,
    ChatHeadController chatHeadController) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Disconnect'),
        content: const Text('Are you sure you want to end this connection?'),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Yes'),
            onPressed: () {
              chatHeadController.removeConnection(
                  userID); // Pozovi funkciju za prekid konekcije
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<void> _showConfirmationDialog(BuildContext context, int currentUserID,
    int connectionID, ChatHeadController chatHeadController) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Confirm Connection'),
        content: const Text('Do you want to confirm this connection?'),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Yes'),
            onPressed: () {
              print(connectionID);
              chatHeadController.acceptRequest(connectionID);
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

Future<String?> _checkConnectionStatus(
    int? listedUserID, chatHeadController) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? currentUserIDString = prefs.getString('user_id');
  int currentUserID = int.parse(currentUserIDString!);

  return chatHeadController.checkConnectionStatus(currentUserID, listedUserID!);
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
