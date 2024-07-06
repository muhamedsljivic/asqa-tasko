import 'package:task_management_app/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:task_management_app/view/screens/chat/chat_head.dart';
import 'package:task_management_app/view/screens/chat/chat_screen.dart';
import 'package:task_management_app/view/screens/company/get_employee_account/get_employee_account.dart';
import 'package:task_management_app/view/screens/company/projects/add_project/add_project.dart';
import 'package:task_management_app/view/screens/company/subscriptions/payment.dart';
import 'package:task_management_app/view/screens/company/subscriptions/subscription.dart';
import 'package:task_management_app/view/screens/company/task_dash_board/task_dash_board.dart';
import 'package:task_management_app/view/screens/company/tasks/cancel_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/completed_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/running_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/starting_tasks.dart';
import 'package:task_management_app/view/screens/company/tasks/tasks.dart';
import 'package:task_management_app/view/screens/employee/e_home/e_home.dart';
import 'package:task_management_app/view/screens/employee/report/report.dart';
import 'package:task_management_app/view/screens/launch/get_started.dart';
import 'package:task_management_app/view/screens/launch/splash_screen.dart';
import 'package:task_management_app/view/screens/notifications/e_notifications.dart';
import 'package:task_management_app/view/screens/profile/c_profile.dart';
import 'package:task_management_app/view/screens/profile/e_profile.dart';
import 'package:task_management_app/view/screens/profile/edit_profile/c_profile_edit.dart';
import 'package:task_management_app/view/screens/profile/edit_profile/e_profile_edit.dart';
import 'package:task_management_app/view/screens/public_profile/public_profile.dart';
import 'package:task_management_app/view/screens/public_profile/public_profile_detail.dart';
import 'package:task_management_app/view/screens/user/forgot_password/reset.dart';
import 'package:task_management_app/view/screens/user/login/login.dart';
import 'package:task_management_app/view/screens/user/sign_up/sign_up.dart';
import 'package:get/get.dart';

class AppRoutes {
  static final pages = [
    GetPage(
      name: AppLinks.splashScreen,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppLinks.getStarted,
      page: () => const GetStarted(),
    ),
    GetPage(
      name: AppLinks.login,
      page: () => const Login(),
    ),
    GetPage(
      name: AppLinks.signup,
      page: () => const SignUp(),
    ),
    GetPage(
      name: AppLinks.bottomNavBar,
      page: () => BottomNavBar(),
    ),
    GetPage(
      name: AppLinks.chatHead,
      page: () => const ChatHead(),
    ),
    GetPage(
      name: AppLinks.chatScreen,
      page: () => ChatScreen(),
    ),
    GetPage(
      name: AppLinks.forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),

    //  Employee Screens
    GetPage(
      name: AppLinks.eHome,
      page: () => const EHome(),
    ),
    GetPage(
      name: AppLinks.eNotifications,
      page: () => const ENotifications(),
    ),
    GetPage(
      name: AppLinks.eProfile,
      page: () => const EProfile(),
    ),
    GetPage(
      name: AppLinks.eProfileEdit,
      page: () => const EProfileEdit(),
    ),
    GetPage(
      name: AppLinks.report,
      page: () => const Report(),
    ),
    //  Employee Screens

    // Tasks
    GetPage(
      name: AppLinks.tasks,
      page: () => const Tasks(),
    ),
    GetPage(
    name: AppLinks.taskDashBoard,
    page: () => TaskDashBoard(
      id: Get.arguments['id'],
      projectTitle: Get.arguments['projectTitle'],
      projectDesc: Get.arguments['projectDesc'],
      urgentProject: Get.arguments['urgentProject'],
      projectProgress: Get.arguments['projectProgress'],
      indicatorProgress: Get.arguments['indicatorProgress'],
      haveRequestToJoin: Get.arguments['haveRequestToJoin'],
   
      projectStatus: Get.arguments['projectStatus'],
    ),
  ),

    GetPage(
      name: AppLinks.createProject,
      page: () => AddProject(),
    ),
    GetPage(
      name: AppLinks.startingTasks,
      page: () => const StartingTasks(),
    ),
    GetPage(
      name: AppLinks.runningTasks,
      page: () => const RunningTasks(),
    ),
    GetPage(
      name: AppLinks.completedTasks,
      page: () => const CompletedTasks(),
    ),
    GetPage(
      name: AppLinks.cancelTasks,
      page: () => const CancelTasks(),
    ),
    // Tasks

    //Company Screens
    GetPage(
      name: AppLinks.cProfile,
      page: () => const CProfile(),
    ),
    GetPage(
      name: AppLinks.cProfileEdit,
      page: () => const CProfileEdit(),
    ),
    GetPage(
      name: AppLinks.getEmployeeAccount,
      page: () => const GetEmployeeAccount(),
    ),
    GetPage(
      name: AppLinks.publicProfile,
      page: () => const PublicProfile(),
    ),
    GetPage(
      name: AppLinks.publicProfileDetail,
      page: () => PublicProfileDetail(),
    ),
    GetPage(
      name: AppLinks.subscription,
      page: () => const Subscription(),
    ),
    GetPage(
      name: AppLinks.payment,
      page: () => const Payment(),
    ),
  ];
}

class AppLinks {
  static const splashScreen = '/splash_screen';
  static const getStarted = '/get_started';
  static const login = '/login';
  static const signup = '/sign_up';
  static const forgotPassword = '/forgot_password';
  static const bottomNavBar = '/bottom_nav_bar';
  static const chatHead = '/chat_head';
  static const chatScreen = '/chat_screen';

//  Tasks
  static const tasks = '/tasks';
  static const taskDashBoard = '/task_dash_board';
  static const createProject = '/create_project';
  static const startingTasks = '/starting_tasks';
  static const runningTasks = '/running_tasks';
  static const completedTasks = '/completed_tasks';
  static const cancelTasks = '/cancel_tasks';

//  Tasks

//  Employee Screens
  static const eHome = '/e_home';
  static const eProfile = '/e_profile';
  static const eProfileEdit = '/e_profile_edit';
  static const eNotifications = '/e_notifications';
  static const report = '/report';

//Company Screens
  static const cProfile = '/c_profile';
  static const cProfileEdit = '/c_profile_edit';
  static const getEmployeeAccount = '/get_employee_account';
  static const publicProfile = '/public_profile';
  static const publicProfileDetail = '/public_profile_detail';
  static const subscription = '/subscription';
  static const payment = '/payment';
}
