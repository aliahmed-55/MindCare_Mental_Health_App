import 'package:mindcare_chatbot/models/activity_tag_model.dart';
import 'package:mindcare_chatbot/models/exercise_card_model.dart';
import 'package:flutter/material.dart';

final List<ExerciseCardModel> exerciseList = [
  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Breathwork', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),
  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: "Meditation", bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),

  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Relaxation', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),
  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: "Meditation", bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),
  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Depression', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),
  ExerciseCardModel(
    title: 'Breathing Exercise',
    description: 'Helps you relax and reduce stress.',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Sleep', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
    sliderValue: 0.5,
    sliderLabel: 'complete',
  ),
];
