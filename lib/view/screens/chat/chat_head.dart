import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_app/controller/chat_controller/chat_head_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatHead extends StatefulWidget {
  const ChatHead({Key? key}) : super(key: key);

  @override
  State<ChatHead> createState() => _ChatHeadState();
}

class _ChatHeadState extends State<ChatHead> {
  final ChatHeadController chatHeadController = Get.find<ChatHeadController>();
  Future<String?> _initializeConnectionStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? currentUserIDString = prefs.getString('user_id');
    int currentUserID = int.parse(currentUserIDString ?? '0');

    // Dohvatite kontroler
    final chatHeadController = Get.find<ChatHeadController>();

    // Proslijedite userID kako bi kontroler mogao dobiti status
    return await chatHeadController.checkConnectionStatus(
        currentUserID, currentUserID);
  }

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

                                  if (_currentIndex == 0) {
                                    chatHeadController
                                        .fetchConnections()
                                        .then((_) {
                                      chatHeadController
                                          .update(); // Sigurno ažuriraj UI
                                    });
                                  } else {
                                    chatHeadController
                                        .fetchConnections()
                                        .then((_) {
                                      chatHeadController
                                          .update(); // Sigurno ažuriraj UI
                                    });
                                  }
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
            var recommendedUsers = controller.getRecommendedUsers();
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index >= recommendedUsers.length) {
                    return null;
                  }
                  var data = recommendedUsers[index];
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
                childCount: recommendedUsers.length,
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
            var filteredConnections = controller.connectionsSearch
                .where((user) => user.connectionStatus == 'accepted')
                .toList();

            if (filteredConnections.isEmpty) {
              return SliverToBoxAdapter(
                child: Center(child: Text('No connections found')),
              );
            }

            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  var data = filteredConnections[index];
                  return ChatHeadTiles(
                    name: data.name,
                    lastName: data.lastName,
                    userID: data.userID,
                    email: data.email,
                    isRecommendedList: false,
                    profileImage: data.profileImage,
                    connectionID: data.connectionID,
                    connectionStatus: data.connectionStatus,
                  );
                },
                childCount: filteredConnections.length,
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
            controller.fetchConnections();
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

class ChatHeadTiles extends StatefulWidget {
  final int? connectionID;
  final String? profileImage, name, lastName, msg, time, email;
  final int? userID;
  final bool? online, unreadMsg, isRecommendedList;
  final String? connectionStatus;

  const ChatHeadTiles({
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

  @override
  _ChatHeadTilesState createState() => _ChatHeadTilesState();
}

class _ChatHeadTilesState extends State<ChatHeadTiles> {
  Future<String?>? _connectionStatusFuture;
  int? _currentUserID;
  Timer? _cancelTimer;
  int _remainingSeconds = 0;
  bool _isCanceling = false;

  @override
  void initState() {
    super.initState();
    _connectionStatusFuture = _initializeConnectionStatus();
  }

  @override
  void dispose() {
    _cancelTimer?.cancel(); // Cancel the timer when widget is disposed
    super.dispose();
  }

  Future<String?> _initializeConnectionStatus() async {
    // Get current user ID
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? currentUserIDString = prefs.getString('user_id');
    int currentUserID = int.parse(currentUserIDString ?? '0');
    _currentUserID = currentUserID;

    // Get connection status
    final chatHeadController = Get.find<ChatHeadController>();
    return await chatHeadController.checkConnectionStatus(
        currentUserID, widget.userID!);
  }

  String _formatRemainingTime() {
    int minutes = _remainingSeconds ~/ 60;
    int seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _connectionStatusFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          // While the future is loading, show a loading indicator
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          // Handle errors here
          return Center(child: Text('Error loading data'));
        }

        // Data is available
        String? connectionStatus = snapshot.data;
        print('Connection Status: $connectionStatus');

        if (_currentUserID == null) {
          // If _currentUserID is still null, show a loading indicator
          return Center(child: CircularProgressIndicator());
        }

        if (widget.userID == _currentUserID) {
          // Don't display the current user
          return SizedBox.shrink();
        }

        if (widget.isRecommendedList == true &&
            connectionStatus == "accepted") {
          return SizedBox.shrink();
        } else if (widget.isRecommendedList == false) {
          connectionStatus =
              "accepted"; // Uvijek prikazuj Disconnect dugme u My Connections tabu
        }

        // Determine button text and action based on connection status
        String buttonText = '';
        Color buttonColor = kPrimaryColor;
        VoidCallback? onPressed;

        if (_isCanceling) {
          buttonText = _formatRemainingTime();
          buttonColor = Colors.grey; // Color for the disabled state
          onPressed = null; // Disable button
        } else {
          switch (connectionStatus) {
            case 'cancel_request': // Inicijator vidi "Cancel Request"
              buttonText = "Cancel Request";
              buttonColor = Colors.orange;
              onPressed = () async {
                final chatHeadController = Get.find<ChatHeadController>();
                var connection = chatHeadController.findConnection(
                    widget.connectionID!, _currentUserID!);
                if (connection != null) {
                  int connectionDbId = connection['id'];
                  await chatHeadController.cancelConnection(connectionDbId);
                    chatHeadController.startCooldown(widget.userID!);
                  _startCancelTimer(); 
                  setState(() {
                    _connectionStatusFuture = _initializeConnectionStatus();
                  });
                }
              };
              break;

             case 'should_confirm':
              buttonText = "Confirm";
              buttonColor = Colors.green;
              onPressed = () async {
                final chatHeadController = Get.find<ChatHeadController>();
                var connection = chatHeadController.findConnection(
                    widget.connectionID!, _currentUserID!);
                var connection2 = chatHeadController.findConnection(
                    _currentUserID!, widget.connectionID!);
                if (connection != null) {
                  int connectionDbId = connection['id'];
                  _showConfirmationDialog(connectionDbId);
                } else if (connection2 != null) {
                  int connectionDbId = connection2['id'];
                  _showConfirmationDialog(connectionDbId);
                }
              };
              break;

            case 'connect': // Ako nema veze
              buttonText = "Connect";
              buttonColor = Colors.blue;
              onPressed = () async {
                final chatHeadController = Get.find<ChatHeadController>();
                await chatHeadController.sendConnection(
                    _currentUserID!, widget.userID!);
                setState(() {
                  _connectionStatusFuture =
                      _initializeConnectionStatus(); // Refresh status
                });
              };
              break;

            case 'accepted': // Veza već postoji
              buttonText = "Disconnect";
              buttonColor = Colors.red;
              onPressed = () async {
                _showDisconnectConfirmationDialog(widget.connectionID!);
              };
              break;

            default:
              buttonText = '';
              buttonColor = kPrimaryColor;
              onPressed = null; // No action
          }
        }

        String imageURL =
            widget.profileImage != null && widget.profileImage!.isNotEmpty
                ? widget.profileImage!
                : 'assets/images/user.png';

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
                    child: Image.network(
                      'https://app.asqa-tasko.com/${imageURL}',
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
                    ),
                  ),
                ],
              ),
              title: MyText(
                text: '${widget.name ?? ''} ${widget.lastName ?? ''}',
                weight: FontWeight.w500,
                color: kBlackColor2,
                paddingBottom: 5,
                maxLines: 1,
                overFlow: TextOverflow.ellipsis,
              ),
              subtitle: MyText(
                text: widget.email ?? '',
                size: 12,
                maxLines: 1,
                overFlow: TextOverflow.ellipsis,
                color:
                    widget.unreadMsg == true ? kBlackColor2 : kDarkPurpleColor,
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: onPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                    ),
                    child: Text(buttonText),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _startCancelTimer() {
    setState(() {
      _remainingSeconds = 60; // Set the countdown time in seconds
      _isCanceling = true;
    });

    _cancelTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
        setState(() {
          _isCanceling = false;
        });
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  Future<void> _showConfirmationDialog(int connectionID) async {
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
              onPressed: () async {
                final chatHeadController = Get.find<ChatHeadController>();
                await chatHeadController.acceptRequest(connectionID);
                setState(() {
                  _connectionStatusFuture =
                      _initializeConnectionStatus(); // Refresh status
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _showDisconnectConfirmationDialog(int connectionID) async {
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
              onPressed: () async {
                final chatHeadController = Get.find<ChatHeadController>();
                await chatHeadController.removeConnection(connectionID);
                setState(() {
                  _connectionStatusFuture =
                      _initializeConnectionStatus(); // Refresh status
                });
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
