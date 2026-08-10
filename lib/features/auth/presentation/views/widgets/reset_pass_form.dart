import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/functions/validations/email_validator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/auth/presentation/view_models/reset_pass/reset_pass_cubit.dart';

class ResetPassForm extends StatefulWidget {
  const ResetPassForm({super.key});

  @override
  State<ResetPassForm> createState() => _ResetPassFormState();
}

class _ResetPassFormState extends State<ResetPassForm> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextField(
            labelText: "",
            hintText: "your@gmail.com",
            prefixIcon: Icons.email_outlined,
            controller: _emailController,
            validator: validateEmail,
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      BlocProvider.of<ResetPassCubit>(
                        context,
                      ).resetPass(_emailController.text.trim());
                    }
                  },
                  text: "Send Reset Link",
                  backgroundColor: AppColors.purple500,
                  textColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
