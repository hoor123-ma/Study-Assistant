import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';

class AddTaskField extends StatelessWidget {
  final TextEditingController controller;
  final void Function()? onAddPressed;
  final void Function()? onCancelPressed;
  const AddTaskField({
    super.key,
    this.onAddPressed,
    this.onCancelPressed,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 50,
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.all(1),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: Icon(Icons.circle_outlined, size: 15),
            hint: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text("Task title"),
            ),
            suffix: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: IconButton(
                    onPressed: onAddPressed,
                    icon: Icon(Icons.check, size: 20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: IconButton(
                    onPressed: onCancelPressed,
                    icon: Icon(Icons.cancel_outlined, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
