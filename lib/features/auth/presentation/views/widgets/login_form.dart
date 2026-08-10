import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/functions/validations/email_validator.dart';
import 'package:study_assistant/core/utils/functions/validations/password_validator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_password_field.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/auth/presentation/view_models/signin/signin_cubit.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            controller: emailController,
            labelText: "Email",
            prefixIcon: Icons.email_outlined,
            hintText: "your.email@example.com",
            validator: validateEmail,
          ),
          SizedBox(height: 10),
          CustomPasswordField(
            controller: passwordController,
            labelText: "Password",
            prefixIcon: Icons.lock_outline,
            hintText: "********",
            validator: validatePassword,
          ),
          SizedBox(height: 10),
          TextButton(
            child: Text(
              "Forgot password?",
              style: TextStyle(
                color: AppColors.primaryLight,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            onPressed: () {
              GoRouter.of(context).push(AppRouter.resetPassRoute);
            },
          ),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: "Login",
                  backgroundColor: AppColors.primaryLight,
                  textColor: AppColors.accentLight,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SigninCubit>().signIn(
                        emailController.text,
                        passwordController.text,
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
