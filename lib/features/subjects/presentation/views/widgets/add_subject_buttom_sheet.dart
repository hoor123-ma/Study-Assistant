import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_text_form_field.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/addsubject/addsubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/custom_icon_emoji.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_color.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/subject_preview.dart';

class AddSubjectButtomSheet extends StatefulWidget {
  const AddSubjectButtomSheet({super.key});

  @override
  State<AddSubjectButtomSheet> createState() => _AddSubjectButoomSheetState();
}

class _AddSubjectButoomSheetState extends State<AddSubjectButtomSheet> {
  TextEditingController subjectController = TextEditingController();
  int iconSelectedIndex = 0;
  int colorSelectedIndex = 0;
  final List<String> subjectEmojis = [
    "📘", // General
    "📐", // Math
    "🧪", // Chemistry
    "⚛️", // Physics
    "🧬", // Biology
    "💻", // Programming
    "📖", // Arabic / Reading
    "🇬🇧", // English
    "🌍", // Geography
  ];
  final List<Color> subjectColors = [
    Color(0xFF8B5CF6), // Purple
    Color(0xFF3B82F6), // Blue
    Color(0xFF10B981), // Green
    Color(0xFFF59E0B), // Amber
    Color(0xFFEF4444), // Red
    Color(0xFFEC4899), // Pink
    Color(0xFF06B6D4), // Cyan

    Color(0xFFF97316), // Orange
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: 8,
        left: 8,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: BlocListener<AddSubjectCubit, AddSubjectState>(
        listener: (context, state) {
          if (state is AddSubjectSuccess) {
            BlocProvider.of<GetAllSubjectsCubit>(context).getAllSubject(
              getIt<SharedPreferencesService>()
                  .get(currentUserIdKey)
                  .toString(),
            );
            context.pop();
          }
          if (state is AddSubjectFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errMessage)));
          }
        },
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text("New Subject", style: AppStyles.blackTitle3),
                SizedBox(height: 30),
                SubjectPreview(
                  titel: subjectController.text.isEmpty
                      ? "Subject name"
                      : subjectController.text,
                  icon: subjectEmojis[iconSelectedIndex],
                  color: subjectColors[colorSelectedIndex],
                ),
                SizedBox(height: 30),
                CustomTextField(
                  labelText: "subject name",
                  hintText: "e.g. Mathematics",
                  controller: subjectController,
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
                SizedBox(height: 10),
                Text("Icon"),
                SizedBox(height: 5),
                buildIcons(),
                SizedBox(height: 10),
                Text("Color"),
                SizedBox(height: 5),
                buildcolors(),
                SizedBox(height: 10),
                Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomButton(
                      text: "Create subject",
                      backgroundColor: AppColors.purple500,
                      textColor: Colors.white,
                      onPressed: () {
                        SubjectModel subject = SubjectModel(
                          colorValue: subjectColors[colorSelectedIndex].value,
                          name: subjectController.text,
                          emoji: subjectEmojis[iconSelectedIndex],
                        );
                        context.read<AddSubjectCubit>().addSubject(subject);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Wrap buildcolors() {
    return Wrap(
      spacing: 8,
      runSpacing: 5,
      children: List.generate(
        subjectColors.length,
        (index) => SubjectColorsSelection(
          color: subjectColors[index],
          isSelected: colorSelectedIndex == index,
          onTap: () {
            setState(() {
              colorSelectedIndex = index;
            });
          },
        ),
      ),
    );
  }

  Wrap buildIcons() {
    return Wrap(
      spacing: 8,
      runSpacing: 5,
      children: List.generate(
        subjectEmojis.length,
        (index) => CustomIconEmoji(
          emoji: subjectEmojis[index],
          isSelected: iconSelectedIndex == index,
          onTap: () {
            setState(() {
              iconSelectedIndex = index;
            });
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    subjectController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
}
