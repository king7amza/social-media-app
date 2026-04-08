import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_media_app/features/auth/models/user_data_model.dart';
import 'package:social_media_app/features/auth/services/auth_services.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final AuthServices authServices = AuthServicesImpl();

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      await authServices.signIn(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> signUp(String email, String password) async {
    emit(AuthLoading());
    try {
      await authServices.signUp(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await authServices.signOut();
      emit(AuthSignedOut());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> resetPassword(String email) async {
    emit(AuthLoading());
    try {
      await authServices.resetPassword(email: email);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  //TODO: refactor this to return user data using best practices
  Future<void> getCurrentUserData() async {
    emit(AuthLoading());
    try {
      final userData = await authServices.getCurrentUserData();
      if (userData != null) {
        emit(AuthSuccess(userData: userData));
      } else {
        emit(AuthFailure('No user data found'));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }
}
