import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_request_body.dart';
import 'package:doc_doc/features/auth/signup/domain/usecase/sign_up_use_case.dart';
import 'package:doc_doc/features/auth/signup/presentation/cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpCubit(this._signUpUseCase) : super(const SignUpState.initial());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordConfirmationController =
      TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitSignUpStates() async {
    emit(const SignUpState.signUpLoading());
    final response = await _signUpUseCase.call(
      SignUpRequestBody(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        password: passwordController.text,
        passwordConfirmation: passwordConfirmationController.text,
        gender: 0,
      ),
    );

    response.when(success: (signUpResponse) {
      emit(SignUpState.signUpSuccess(signUpResponse));
    },
      failure: (errorHandler) {
        emit(SignUpState.signUpError(error: errorHandler.apiErrorModel.message??""));
      },
    );
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
    return super.close();
  }
}
