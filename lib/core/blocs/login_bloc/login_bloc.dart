import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/core/blocs/login_bloc/login_event.dart';
import 'package:workshop_4/core/blocs/login_bloc/login_state.dart';
import 'package:workshop_4/services/auth_service.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  AuthService authService;
  LoginBloc(this.authService) : super(LoginInitial()) {
    on<LoginedEvent>((event, emit) async {
      emit(LoginLoading());
      bool isLogged = await authService.login(loginModel: event.loginModel);
      print(isLogged);
      emit(
        isLogged
            ? LoginSuccess()
            : LoginError(
                errorMessage:
                    "failed to login, plesae check your information and try again...",
              ),
      );
    });
  }
}
