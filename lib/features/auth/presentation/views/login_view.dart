// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/utils/functions/validations/email_validator.dart';
import 'package:study_assistant/core/utils/functions/validations/password_validator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_password_field.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/core/widgets/logo.dart';
import 'package:study_assistant/features/auth/presentation/view_models/signin/signin_cubit.dart';
import 'package:study_assistant/features/auth/presentation/views/widgets/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SigninCubit, SigninState>(
      listener: (context, state) {
        if (state is SigninFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMesage),
              backgroundColor: Colors.red,
            ),
          );
        }
        if (state is SigninSuccess) {
          GoRouter.of(context).go(AppRouter.mainLayoutRoute, extra: state.user);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is SigninLoding,
          child: Scaffold(
            backgroundColor: AppColors.backgroundLight,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Logo(
                            iconSize: 20,
                            backgroundColor: AppColors.primaryLight,
                            iconColor: AppColors.cardLight,
                          ),
                          SizedBox(width: 8),
                          Text("StudyMate", style: AppStyles.blackTitle2),
                        ],
                      ),
                      SizedBox(height: 30),
                      Text(
                        "Welcome Back",
                        style: AppStyles.blackTitle1.copyWith(fontSize: 27),
                      ),
                      Text(
                        "Login to continue your learning journey",
                        style: AppStyles.greySubTitle1,
                      ),
                      SizedBox(height: 30),
                      LoginForm(),

                      Row(
                        children: [
                          Text(
                            "Don't have an account?",
                            style: AppStyles.greySubTitle1,
                          ),
                          TextButton(
                            onPressed: () {
                              GoRouter.of(context).push(AppRouter.signUpRoute);
                            },
                            child: Text(
                              "Sign Up",
                              style: TextStyle(color: AppColors.primaryLight),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
