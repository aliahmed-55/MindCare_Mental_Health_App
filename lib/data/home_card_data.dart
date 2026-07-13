import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/routes/app_routes.dart';
import 'package:mindcare_chatbot/views/main_screens/chat_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/emergency/emergency_support_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/mood_tracker/mood_tracker_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/motivational_quote_screens/motivational_quote_main_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/resources/resource_screen.dart';
import 'package:mindcare_chatbot/views/main_screens/wellness_activities_screens/wellness_main_screen.dart';
import 'package:mindcare_chatbot/widgets/emergency_screens/emergency_contacts.dart';
import '../models/home_card_model.dart';

List<HomeCardModel> homeCardList = [
  HomeCardModel(
    imagePath: 'assets/images/speech-bubble.png',
    title: 'Chatbot',
    subtitle: 'Your mental health assistant',
    bgColor: Colors.blueAccent,
    buttonText: 'Start',
    buttonColor: Colors.blueAccent,
    cardcolor: Colors.white,
    route: AppRoutes.chat,
  ),
  HomeCardModel(
    imagePath: 'assets/images/like.png',
    title: 'Mood Tracking',
    subtitle: 'Track your emotions',
    bgColor: Colors.pink,
    buttonText: 'Start',
    buttonColor: Colors.pink,
    cardcolor: Colors.white,
    route: AppRoutes.mood,
  ),
  HomeCardModel(
    imagePath: 'assets/images/heartbeat.png',
    title: 'Wellness Activities',
    subtitle: 'Meditation & Exercises',
    bgColor: Colors.green,
    buttonText: 'Start',
    buttonColor: Colors.green,
    cardcolor: Colors.white,
    route: AppRoutes.wellness,
  ),
  HomeCardModel(
    imagePath: 'assets/images/close.png',
    title: 'Motivational Quotes',
    subtitle: 'Daily inspiration',
    bgColor: Colors.purple,
    buttonText: 'Start',
    buttonColor: Colors.purple,
    cardcolor: Colors.white,
    route: AppRoutes.quotes,
  ),
  HomeCardModel(
    imagePath: 'assets/images/book.png',
    title: 'Resources',
    subtitle: 'Experts articles & guides',
    bgColor: Colors.deepPurpleAccent,
    buttonText: 'Start',
    buttonColor: Colors.deepPurpleAccent,
    cardcolor: Colors.white,
    route: AppRoutes.resources,
  ),
  HomeCardModel(
    imagePath: 'assets/images/emergency.png',
    title: 'Emergency',
    subtitle: 'Get immediate help',
    bgColor: Colors.redAccent,
    buttonText: 'Start',
    buttonColor: Colors.redAccent,
    cardcolor: Colors.white,
    route: AppRoutes.emergency,
  ),
];
