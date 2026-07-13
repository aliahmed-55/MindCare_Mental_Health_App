import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/models/activity_tag_model.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/tagchip.dart';
import 'package:mindcare_chatbot/widgets/wellness_activity_screens/timechip.dart';

class ActivityDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final List<ActivityTag> tags;
  final String time;

  const ActivityDetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.tags,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image Section
            Container(
              height: 220,
              width: double.infinity,
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.lightBlueAccent.withOpacity(0.2),
              ),
              child: Image.asset(imagePath),
            ),

            /// Content
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title + Time
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      TimeChip(text: time),
                    ],
                  ),

                  SizedBox(height: 12),

                  /// Description
                  Text(
                    description,
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),

                  SizedBox(height: 16),

                  /// Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: tags
                        .map(
                          (tag) =>
                              TagChip(text: tag.name, bgColor: tag.bgColor),
                        )
                        .toList(),
                  ),

                  SizedBox(height: 40),

                  /// Start Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        'Start Activity',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
