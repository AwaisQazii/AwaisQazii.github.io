import 'package:material_ui/material_ui.dart';

import 'knowledge.dart';

class Knowledges extends StatelessWidget {
  const Knowledges({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            'Knowledge',
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        KnowledgeText(knowledge: 'Flutter, Dart'),
        KnowledgeText(knowledge: 'Full-Stack & Custom API Development'),
        KnowledgeText(knowledge: 'AI Chatbots & LLM Integrations'),
        KnowledgeText(knowledge: 'FinTech, Banking & Loyalty Apps'),
        KnowledgeText(knowledge: 'IoT, Offline Sync & OCR Solutions'),
        KnowledgeText(knowledge: 'Play Store & App Store Publishing'),
        KnowledgeText(knowledge: 'Clean Architecture & System Design'),
        KnowledgeText(knowledge: 'Git & GitHub'),
        KnowledgeText(knowledge: 'Agile, Scrum & Sprint Planning'),
        KnowledgeText(knowledge: 'Project & Product Management'),
        KnowledgeText(knowledge: 'Team Leadership & Mentoring'),
        KnowledgeText(knowledge: 'Client & Stakeholder Management'),
        KnowledgeText(knowledge: 'Requirement Analysis & Business Strategy'),
      ],
    );
  }
}
