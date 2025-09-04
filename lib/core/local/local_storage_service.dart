import 'package:ecommerce/featchers/Login/model/login_response_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorageService {
  static LocalStorageService? _instance;
  static FlutterSecureStorage? _storage;
  String? email;
  static LocalStorageService get instance {
    if (_instance == null) {
      LocalStorageService._init();
    }
    return _instance!;
  }

  LocalStorageService._init() {
    _instance = this;
    _storage = const FlutterSecureStorage();
  }
  Future<String?> getEmail() async {
    return _storage?.read(key: 'email');
  }

  Future<void> setEmail({required String email}) async {
    await _storage?.write(key: 'email', value: email);
  }

  Future<void> setUsername(String username) async {
    await _storage?.write(key: 'username', value: username);
  }

  Future<String?> getUsername() async {
    return _storage?.read(key: 'username');
  }

  Future<void> setUid(String uid) async {
    await _storage?.write(key: 'Uid', value: uid);
  }

  Future<String?> getUid() async {
    return _storage?.read(key: 'Uid');
  }

  Future<void> setPhone(String phone) async {
    await _storage?.write(key: 'phone', value: phone);
  }

  Future<String?> getPhone() async {
    return _storage?.read(key: 'phone');
  }

  Future<void> removeAll() async {
    await _storage?.deleteAll();
  }

  Future<void> setUserData(LoginResponseModel? loginResponseModel) async {
    await setEmail(email: loginResponseModel?.email ?? '');
    await setUsername(loginResponseModel?.username ?? '');
    await setUid(loginResponseModel?.uid ?? '');
    await setPhone(loginResponseModel?.phone ?? '');
    await setUserIsLogin(true);
  }

  Future<void> setUserIsLogin(bool isLogin) async {
    await _storage?.write(key: 'userIsLogin', value: isLogin.toString());
  }

  Future<bool> getUserIsLogin() async {
    final isLoginFormStorage = await _storage?.read(key: 'userIsLogin');
    if (isLoginFormStorage != null && isLoginFormStorage == 'true') {
      return true;
    } else {
      return false;
    }
  }

  Future<LoginResponseModel> getUserData() async {
    final email = await getEmail();
    final username = await getUsername();
    final uid = await getUid();
    final phone = await getPhone();
    return LoginResponseModel(
      email: email ?? '',
      username: username ?? '',
      uid: uid ?? '',
      phone: phone ?? '',
    );
  }
}
