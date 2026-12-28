import 'package:flutter_portfolio/model/project_model.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

String projectActionLabel(String link) {
  final lower = link.toLowerCase();
  if (lower.contains('play.google.com')) return 'Play Store';
  if (lower.contains('pub.dev')) return 'pub.dev';
  if (lower.contains('github.com')) return 'GitHub';
  return 'LinkedIn';
}

String projectPlatformLabel(String link) {
  final lower = link.toLowerCase();
  if (lower.contains('play.google.com')) return 'GOOGLE PLAY';
  if (lower.contains('pub.dev')) return 'PUB.DEV';
  if (lower.contains('github.com')) return 'GITHUB';
  return 'ENTERPRISE';
}

class ProjectLinks extends StatefulWidget {
  final int index;

  const ProjectLinks({super.key, required this.index});

  @override
  State<ProjectLinks> createState() => _ProjectLinksState();
}

class _ProjectLinksState extends State<ProjectLinks> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final project = projectList[widget.index];
    final label = projectActionLabel(project.link);

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => launchUrl(Uri.parse(project.link)),
        ),
      },
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(project.link)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: monoStyle(
                  fontSize: 11.5,
                  color: _hovered ? accent : muted,
                  fontWeight: FontWeight.w500,
                ).copyWith(
                  decoration: _hovered
                      ? TextDecoration.underline
                      : TextDecoration.none,
                  decorationColor: accent,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_outward_rounded,
                size: 13,
                color: _hovered ? accent : muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
