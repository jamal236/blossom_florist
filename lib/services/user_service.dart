class UserService {
  UserService._internal();

  static final UserService instance = UserService._internal();

  String name = "";
  String email = "";
  String phone = "";
  String password = "";

  final List<Map<String, String>> _users = [];

  bool register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    // cek email sudah ada
    for (var user in _users) {
      if (user['email'] == email) {
        return false;
      }
    }

    _users.add({
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    });

    return true;
  }

  bool login({
    required String email,
    required String password,
  }) {
    for (var user in _users) {
      if (user['email'] == email &&
          user['password'] == password) {
        name = user['name']!;
        this.email = user['email']!;
        phone = user['phone']!;
        this.password = user['password']!;
        return true;
      }
    }
    return false;
  }

  void logout() {
    name = "";
    email = "";
    phone = "";
    password = "";
  }

  bool get isLogin => name.isNotEmpty;
}