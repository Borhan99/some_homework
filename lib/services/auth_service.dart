import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workshop_4/core/config/sl.dart';

import '../models/login_model.dart';

class AuthService {
  Dio dio = Dio();
  final String baseUrl = "https://dummyjson.com/auth";
  late Response response;
  Future<bool> login({required LoginModel loginModel}) async {
    try {
      response = await dio.post("$baseUrl/login", data: loginModel.toMap());

      if (response.statusCode == 200) {
        getIt.get<SharedPreferences>().setString(
          "token",
          response.data["accessToken"],
        );
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  void signup() {}
  void signout() {}
}
