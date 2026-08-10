import 'dart:math';

import 'package:flutter/material.dart';
import 'package:study_assistant/features/home/data/tip_model.dart';

final List<TipModel> tips = [
  TipModel(
    title: "Stay Hydrated",
    subTitle: "Drink enough water to keep your brain focused.",
    icon: Icons.water_drop_rounded,
  ),
  TipModel(
    title: "Take Breaks",
    subTitle:
        "Use the Pomodoro technique: 25 minutes of study, 5 minutes of rest.",
    icon: Icons.timer_outlined,
  ),
  TipModel(
    title: "Set Daily Goals",
    subTitle: "Plan your top priorities before starting.",
    icon: Icons.flag_outlined,
  ),
  TipModel(
    title: "Review Regularly",
    subTitle: "Review your notes every day to improve retention.",
    icon: Icons.menu_book_outlined,
  ),
  TipModel(
    title: "Sleep Well",
    subTitle: "A good night's sleep improves memory and concentration.",
    icon: Icons.bedtime_outlined,
  ),
  TipModel(
    title: "Practice Recall",
    subTitle: "Test yourself instead of rereading your notes.",
    icon: Icons.psychology_outlined,
  ),
  TipModel(
    title: "Avoid Multitasking",
    subTitle: "Focus on one task at a time for better productivity.",
    icon: Icons.center_focus_strong,
  ),
  TipModel(
    title: "Stay Consistent",
    subTitle: "Small daily efforts lead to big achievements.",
    icon: Icons.trending_up_outlined,
  ),
  TipModel(
    title: "Reward Yourself",
    subTitle: "Celebrate every completed study session.",
    icon: Icons.emoji_events_outlined,
  ),
  TipModel(
    title: "Keep Your Desk Clean",
    subTitle: "A tidy workspace helps reduce distractions.",
    icon: Icons.cleaning_services_outlined,
  ),
  TipModel(
    title: "Turn Off Notifications",
    subTitle: "Silence your phone while studying.",
    icon: Icons.notifications_off_outlined,
  ),
  TipModel(
    title: "Use Flashcards",
    subTitle: "Flashcards are great for memorizing concepts.",
    icon: Icons.style_outlined,
  ),
  TipModel(
    title: "Study Difficult Topics First",
    subTitle: "Your mind is fresher at the beginning.",
    icon: Icons.school_outlined,
  ),
  TipModel(
    title: "Stay Organized",
    subTitle: "Keep your subjects and tasks up to date.",
    icon: Icons.folder_open_outlined,
  ),
  TipModel(
    title: "Practice Every Day",
    subTitle: "Daily practice builds confidence.",
    icon: Icons.edit_note_outlined,
  ),
  TipModel(
    title: "Use a Timer",
    subTitle: "A timer helps you stay focused and avoid procrastination.",
    icon: Icons.hourglass_bottom_outlined,
  ),
  TipModel(
    title: "Stretch Often",
    subTitle: "Take a minute to stretch during breaks.",
    icon: Icons.accessibility_new_outlined,
  ),
  TipModel(
    title: "Stay Positive",
    subTitle: "Believe in your progress, even if it's slow.",
    icon: Icons.sentiment_satisfied_alt_outlined,
  ),
  TipModel(
    title: "Don't Skip Breakfast",
    subTitle: "A healthy breakfast fuels your brain.",
    icon: Icons.breakfast_dining_outlined,
  ),
  TipModel(
    title: "Reduce Distractions",
    subTitle: "Find a quiet place to study.",
    icon: Icons.volume_off_outlined,
  ),
  TipModel(
    title: "Track Your Progress",
    subTitle: "Seeing improvement keeps you motivated.",
    icon: Icons.bar_chart_outlined,
  ),
  TipModel(
    title: "Ask Questions",
    subTitle: "Don't hesitate to ask when something isn't clear.",
    icon: Icons.help_outline,
  ),
  TipModel(
    title: "Stay Curious",
    subTitle: "Understanding is better than memorizing.",
    icon: Icons.lightbulb_outline,
  ),
  TipModel(
    title: "Read Actively",
    subTitle: "Highlight important ideas while reading.",
    icon: Icons.auto_stories_outlined,
  ),
  TipModel(
    title: "Stay Healthy",
    subTitle: "Exercise regularly to improve focus.",
    icon: Icons.fitness_center_outlined,
  ),
];

TipModel get randomTip => tips[(Random().nextInt(tips.length - 1))];
