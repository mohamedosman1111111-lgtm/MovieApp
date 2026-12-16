import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/errors/auth_failure.dart';
import 'package:movie/features/auth/domain/entities/user_entity.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
import 'package:movie/features/auth/domain/use_cases/login_use_case.dart';
import 'package:movie/features/auth/domain/use_cases/register_use_case.dart';
@injectable
class AuthViewModel extends Cubit<AuthState>{
  RegisterUseCase registerUseCase;
  LoginUseCase loginUseCase;
  AuthViewModel({required this.registerUseCase,required this.loginUseCase}):super(AuthInitial());

  void register(RegisterParameter parameter)async{
    emit(AuthLoading());
   try {var result=await registerUseCase.invoke(parameter);
    result.fold((user){emit(AuthSuccess(user: user));
      }, (failure) {emit(AuthError(failure: failure));
    });
  }catch(exception){
     debugPrint('UnExpected Error: $exception');
     emit(AuthError(failure: UnKnownFailure()));
   }
  }

  void login(LoginParameter parameter)async{
    emit(AuthLoading());
   try {
      var result = await loginUseCase.invoke(parameter);
      result.fold((user) {
        emit(AuthSuccess(user: user));
      }, (failure) {
        emit(AuthError(failure: failure));
      });
    }catch(exception){
     debugPrint('UnExpected Error: $exception');
     emit(AuthError(failure: UnKnownFailure()));
   }
  }



}
sealed class AuthState {}
class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {
   UserEntity user;
  AuthSuccess({required this.user});

}
class AuthError extends AuthState {
   AuthFailure failure;
  AuthError({required this.failure});
}