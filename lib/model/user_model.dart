class UserModel {
  final String username;
  final String token; // The key proof of authentication

  UserModel({required this.username, required this.token});

  // Factory to create a User from the Django JSON response
  factory UserModel.fromJson(Map<String, dynamic> json, String username) {
    return UserModel(
      username: username,
      token: json['token'], // Assuming Django returns {"token": "xyz123"}
    );
  }
}