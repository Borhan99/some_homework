import 'package:workshop_4/models/login_model.dart';

abstract class LoginEvent {}

class LoginedEvent extends LoginEvent {
  final LoginModel loginModel;

  LoginedEvent({required this.loginModel});
}
