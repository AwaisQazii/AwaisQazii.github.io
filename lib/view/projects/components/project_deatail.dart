import 'package:flutter_portfolio/model/project_model.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view/projects/components/project_link.dart';
import 'package:material_ui/material_ui.dart';

class ProjectDetail extends StatelessWidget {
  const ProjectDetail({
    super.key,
    required this.index,
    required this.isHovered,
    required this.onOpenCaseStudy,
  });

  final int index;
  final bool isHovered;
  final VoidCallback onOpenCaseStudy;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final project = projectList[index];
    final platform = projectPlatformLabel(project.link);

    final metaColumn = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ActionTrigger(
          onTap: onOpenCaseStudy,
          child: Container(
            height: 44,
            width: 44,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
              border: Border.all(color: borderColor, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.asset(
                project.image,
                width: 32,
                height: 32,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${project.category.toUpperCase()} · $platform',
                style: monoStyle(
                  color: accent,
                  fontSize: 10.5,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                project.role,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: muted,
                      fontSize: 12.5,
                    ),
              ),
            ],
          ),
        ),
      ],
    );

    final bodyColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row: clickable title + external link
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: _ActionTrigger(
                  onTap: onOpenCaseStudy,
                  builder: (hovered, focused) => Text(
                    project.name,
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: ink,
                          fontSize: isMobile ? 20 : 22,
                          decoration: (hovered || isHovered)
                              ? TextDecoration.underline
                              : TextDecoration.none,
                          decorationColor: accent,
                          decorationThickness: 1.5,
                        ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ProjectLinks(index: index),
          ],
        ),
        const SizedBox(height: 10),

        // What I worked on / key contribution (fully selectable)
        if (project.contribution != null) ...[
          Text(
            project.contribution!,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: ink.withValues(alpha: 0.92),
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                  height: 1.55,
                ),
          ),
          const SizedBox(height: 8),
        ],

        // Current app description kept below (fully selectable)
        Text(
          project.description,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: muted,
                fontSize: 13.5,
                height: 1.6,
              ),
        ),
        const SizedBox(height: 14),

        // Bottom row: monospace stack tags + explicit case study trigger
        Wrap(
          spacing: 16,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              project.tags.join('  ·  '),
              style: monoStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
            _ActionTrigger(
              onTap: onOpenCaseStudy,
              builder: (hovered, focused) => Text(
                'Read case study →',
                style: monoStyle(
                  color: (hovered || isHovered) ? accent : ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ).copyWith(
                  decoration:
                      hovered ? TextDecoration.underline : TextDecoration.none,
                  decorationColor: accent,
                ),
              ),
            ),
          ],
        ),
      ],
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          metaColumn,
          const SizedBox(height: spaceSm),
          bodyColumn,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 240, child: metaColumn),
        const SizedBox(width: 32),
        Expanded(child: bodyColumn),
      ],
    );
  }
}

class _ActionTrigger extends StatefulWidget {
  const _ActionTrigger({
    required this.onTap,
    this.child,
    this.builder,
  });

  final VoidCallback onTap;
  final Widget? child;
  final Widget Function(bool hovered, bool focused)? builder;

  @override
  State<_ActionTrigger> createState() => _ActionTriggerState();
}

class _ActionTriggerState extends State<_ActionTrigger> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onTap(),
        ),
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: widget.builder != null
              ? widget.builder!(_hovered, _focused)
              : widget.child!,
        ),
      ),
    );
  }
}
