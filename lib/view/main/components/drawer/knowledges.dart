import 'package:flutter/material.dart';

import 'knowledge.dart';

class Knowledges extends StatelessWidget {
  const Knowledges({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text(
            'Knowledge',
            style: TextStyle(color: Colors.white),
          ),
        ),
        KnowledgeText(knowledge: 'Flutter, Dart'),
        KnowledgeText(knowledge: 'Git, GitHub, CI/CD'),
        KnowledgeText(knowledge: 'REST APIs & Third-Party Integrations'),
        KnowledgeText(knowledge: 'FinTech, Banking & Loyalty Apps'),
        KnowledgeText(knowledge: 'IoT, Offline Sync & OCR Solutions'),
        KnowledgeText(knowledge: 'Play Store & App Store Publishing'),
        KnowledgeText(knowledge: 'Solution Architecture & Code Review'),
        KnowledgeText(knowledge: 'Agile, Scrum & Sprint Planning'),
        KnowledgeText(knowledge: 'Project & Product Management'),
        KnowledgeText(knowledge: 'Team Leadership & Mentoring'),
        KnowledgeText(knowledge: 'Client & Stakeholder Management'),
        KnowledgeText(knowledge: 'Requirement Analysis & Business Strategy'),
      ],
    );
  }
}
