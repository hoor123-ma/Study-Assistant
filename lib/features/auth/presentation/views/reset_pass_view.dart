import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/utils/functions/validations/email_validator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/auth/presentation/view_models/reset_pass/reset_pass_cubit.dart';
import 'package:study_assistant/features/auth/presentation/views/widgets/reset_pass_form.dart';

class ResetPassView extends StatelessWidget {
  const ResetPassView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: GoRouter.of(context).pop,
          icon: Icon(Icons.arrow_back, color: Colors.grey, size: 18),
        ),
      ),
      body: SafeArea(
        child: BlocListener<ResetPassCubit, ResetPassState>(
          listener: (context, state) {
            if (state is ResetPassFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errMess),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (state is ResetPassSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Password reset email sent successfully."),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );

              Future.delayed(const Duration(seconds: 2), () {
                if (context.mounted) {
                  GoRouter.of(context).pop();
                }
              });
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 30,
                vertical: MediaQuery.sizeOf(context).height * 0.15,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Forgot password?", style: AppStyles.blackTitle2),
                    Text(
                      "Enter your email and we'll send you a reset link.",
                      style: AppStyles.greySubTitle1,
                    ),
                    ResetPassForm(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
