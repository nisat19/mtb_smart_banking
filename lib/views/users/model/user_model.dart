class UserModel {
  int id;
  String email;
  String firstName;
  String lastName;
  String avatar;
  String? nid;

  UserModel(
      {required this.id,
      required this.email,
      required this.firstName,
      required this.lastName,
      required this.avatar,
      this.nid});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      avatar: json['avatar'],
      nid: json['nid'],
    );
  }
}
