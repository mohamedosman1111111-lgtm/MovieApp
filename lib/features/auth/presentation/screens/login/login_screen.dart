import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movie/core/di/di.dart';
import 'package:movie/core/resources/assets_manager.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/core/resources/font_manager.dart';
import 'package:movie/core/resources/values_manager.dart';
import 'package:movie/core/routes_manager/routes.dart';
import 'package:movie/core/utils/dialog_utils.dart';
import 'package:movie/core/utils/validators.dart';
import 'package:movie/core/widgets/custom_button.dart';
import 'package:movie/core/widgets/custom_text_button.dart';
import 'package:movie/core/widgets/custom_text_field.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/presentation/view_model/auth_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  var viewModel = getIt<AuthViewModel>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: BlocProvider.value(
        value: viewModel,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(child: Image.asset(ImageAssets.appLogo)),
                  SizedBox(height: 69.h),
                  CustomTextField(
                    hintText: "Email",
                    controller: emailController,
                    validator: AppValidators.validateEmail,
                    prefixIcon: Icons.email,
                  ),
                  SizedBox(height: 22.h),
                  CustomTextField(
                    hintText: "Password",
                    controller: passwordController,
                    validator: AppValidators.validateLoginPassword,
                    prefixIcon: Icons.lock,
                    isPassword: true,
                    suffixIcon: Icon(
                      Icons.visibility_off,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: AppSize.s16.h),
                  Row(
                    children: [
                      Spacer(),
                      CustomTextButton(
                        text: "Forget Password ?",
                        fontWeight: FontWeightManager.regular,
                        onTap: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: AppSize.s32.h),
                  BlocListener<AuthViewModel, AuthState>(
                    listener: (BuildContext context, AuthState state) {
                      if (state is AuthLoading) {
                        DialogUtils.showLoading(context, dismissible: false);
                      } else if (state is AuthError) {
                        DialogUtils.hideDialog(context);
                        DialogUtils.showToast(state.failure.message, Colors.red);
                      } else if (state is AuthSuccess) {
                        DialogUtils.hideDialog(context);
                        DialogUtils.showToast("Welcome back", Colors.green);
                        Navigator.pushReplacementNamed(context, Routes.mainLayoutRoute);
                      }
                    },
                    child: CustomButton(
                      text: "Login",
                      fontWeight: FontWeightManager.regular,
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) return;
                        viewModel.login(
                          LoginParameter(
                            email: emailController.text.trim(),
                            password: passwordController.text,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 22.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t Have Account ? ",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.white,
                        ),
                      ),
                      CustomTextButton(
                        text: "Create One",
                        onTap: () {
                          Navigator.pushReplacementNamed(context, Routes.registerRoute);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 27.h),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(color: ColorManager.primaryYellow, indent: 80.w),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
                        child: Text(
                          "OR",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: ColorManager.primaryYellow,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: ColorManager.primaryYellow, endIndent: 80.w),
                      ),
                    ],
                  ),
                  SizedBox(height: 28.h),
                  CustomButton(
                    text: "Login With Google",
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    prefixIcon: SvgPicture.asset(SvgAssets.googleIcon),
                    onPressed: () {},
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
