class RegisterUser {
  final String id;
  final String email;
  

  RegisterUser({
    required this.email,
    required this.id,
  });

  factory RegisterUser.fromMap(Map<String, dynamic> json) {
    return RegisterUser(
      id: json['id'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
    };
  }
}