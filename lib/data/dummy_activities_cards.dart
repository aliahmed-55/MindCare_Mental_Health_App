import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import '../models/activity_tag_model.dart';

final List<ActivityModel> dummyActivities = [
  ActivityModel(
    title: 'Breathing Exercise',
    description: '4-7-8 breathing technique for relaxation',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Breathwork', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
  ),
  ActivityModel(
    title: 'Morning Yoga',
    description: 'Gentle yoga to start your day',
    imagePath: 'assets/images/MindCare logo.png',
    time: '10 min',
    tags: [ActivityTag(name: 'Yoga', bgColor: Colors.green.withOpacity(0.2))],
  ),
  ActivityModel(
    title: 'Breathing Exercise',
    description: '4-7-8 breathing technique for relaxation',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Breathwork', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
  ),
  ActivityModel(
    title: 'Morning Yoga',
    description: 'Gentle yoga to start your day',
    imagePath: 'assets/images/MindCare logo.png',
    time: '10 min',
    tags: [ActivityTag(name: 'Yoga', bgColor: Colors.green.withOpacity(0.2))],
  ),
  ActivityModel(
    title: 'Breathing Exercise',
    description: '4-7-8 breathing technique for relaxation',
    imagePath: 'assets/images/MindCare logo.png',
    time: '5 min',
    tags: [
      ActivityTag(name: 'Breathwork', bgColor: Colors.blue.withOpacity(0.2)),
      ActivityTag(name: 'Beginner', bgColor: Colors.black12),
    ],
  ),
  ActivityModel(
    title: 'Morning Yoga',
    description: 'Gentle yoga to start your day',
    imagePath: 'assets/images/MindCare logo.png',
    time: '10 min',
    tags: [ActivityTag(name: 'Yoga', bgColor: Colors.green.withOpacity(0.2))],
  ),
];
