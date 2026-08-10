import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/functions/validations/email_validator.dart';
import 'package:study_assistant/core/utils/functions/validations/name_validator.dart';
import 'package:study_assistant/core/utils/functions/validations/password_validator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_password_field.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/auth/presentation/view_models/signup/signup_cubit.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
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
            controller: nameController,
            labelText: "Full Name",
            prefixIcon: Icons.person_outlined,
            hintText: "John Doe",
            validator: validateFullName,
          ),
          SizedBox(height: 10),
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
          SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: "Create Account",
                  backgroundColor: AppColors.primaryLight,
                  textColor: AppColors.accentLight,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<SignupCubit>().signUp(
                        emailController.text,
                        passwordController.text,
                        nameController.text,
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
