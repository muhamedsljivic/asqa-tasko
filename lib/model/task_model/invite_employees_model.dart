class InviteEmployeesModel {
  final String profileImage;
  final String name;
  final String status;
  bool isSelected;

  InviteEmployeesModel({
    required this.profileImage,
    required this.name,
    required this.status,
    this.isSelected = false,
  });
}
