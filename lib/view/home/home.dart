import 'package:flutter_portfolio/view/about/about_view.dart';
import 'package:flutter_portfolio/view/contact/contact_view.dart';
import 'package:flutter_portfolio/view/experience/experience_view.dart';
import 'package:flutter_portfolio/view/intro/introduction.dart';
import 'package:flutter_portfolio/view/main/main_view.dart';
import 'package:flutter_portfolio/view/notes/notes_view.dart';
import 'package:flutter_portfolio/view/projects/project_view.dart';
import 'package:flutter_portfolio/view/services/services_view.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainView(
      pages: [
        const Introduction(),
        ProjectsView(),
        const ExperienceView(),
        const NotesView(),
        const AboutView(),
        const ServicesView(),
        const ContactView(),
      ],
    );
  }
}
