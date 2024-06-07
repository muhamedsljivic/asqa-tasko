import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:async';

import 'package:task_management_app/model/task_model/invite_employees_model.dart';
import 'package:task_management_app/model/task_model/task_model.dart';

class TaskController extends GetxController {
  var tasks = <TaskModel>[].obs;
  var isLoading = false.obs;
  var taskType = 0.obs;  // Dodajemo varijablu taskType
  Timer? _timer;

  // Lista zaposlenika
  final List<InviteEmployeesModel> allEmployees = [
    InviteEmployeesModel(
      profileImage: 'assets/images/dummy_public_accounts/d1.png',
      name: 'Livia Lipshutz',
      status: 'UI UX Designer',
      isSelected: false,
    ),
    InviteEmployeesModel(
      profileImage: 'assets/images/dummy_public_accounts/d2.png',
      name: 'Maren Lubin',
      status: 'UI UX Designer',
      isSelected: false,
    ),
    // Dodajte ostale zaposlenike
  ];

  List<InviteEmployeesModel> get getAllEmployees => allEmployees;

  void selectEmployees(
    String? profileImage,
    String name,
    String status,
    bool isSelected,
    int index,
  ) {
    var data = allEmployees[index];
    data.isSelected = !data.isSelected;
    update();
  }

  void choseTaskType(int index) {
    taskType.value = index;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
    startAutoRefresh();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void startAutoRefresh() {
    _timer = Timer.periodic(Duration(minutes: 5), (timer) {
      fetchTasks();
    });
  }
void fetchTasks() async {
  isLoading.value = true;

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString('token');
  String? userId = prefs.getString('user_id');

  final response = await http.get(
    Uri.parse('https://app.asqa-tasko.com/api/v1/tasks/my/$userId'),
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    },
  );

  print('Status Code: ${response.statusCode}');
  print('Response Body: ${response.body}');

  if (response.statusCode == 200) {
    var responseData = json.decode(response.body);

    if (responseData['data'] is List) {
      var data = responseData['data'] as List;
      tasks.value = data.map((json) => TaskModel.fromJson(json)).toList();
      print('Broj zadataka: ${tasks.length}');
    } else {
      print('Greška: Očekivana lista, ali dobiven je ${responseData['data'].runtimeType}');
      tasks.value = [];  // Resetirajte listu zadataka
    }
  } else {
    Get.snackbar('Error', 'Failed to load tasks');
  }

  isLoading.value = false;
}



  List<TaskModel> get getTasks => tasks.toList();

  void selectTasksToDo(String taskName, bool isSelected, int index) {
    var data = tasks[index];
    data.isSelected = !data.isSelected;
    tasks[index] = data;  // Update the task in the list
    update();
  }
}
