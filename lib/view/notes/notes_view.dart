import 'package:flutter_portfolio/model/engineering_note_model.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  void _showNoteDialog(BuildContext context, EngineeringNote note) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.sizeOf(context).width < mobileBreakpoint;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final surface = isDark ? darkColor : lightSecondarySurface;
    final calloutBg = isDark ? bgColor : primaryColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.all(spaceMd),
          child: SelectionArea(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Container(
                padding: EdgeInsets.all(isMobile ? 20 : 28),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'NOTE ${note.number} · ${note.topic} · ${note.readTime.toUpperCase()}',
                                  style: monoStyle(
                                    color: accent,
                                    fontSize: 10.5,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  note.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                        color: ink,
                                        fontSize: isMobile ? 20 : 24,
                                        height: 1.25,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: IconButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              icon: Icon(Icons.close_rounded, color: muted),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: spaceSm),
                      Divider(color: borderColor, height: 1),
                      const SizedBox(height: spaceMd),

                      // Sections
                      for (final section in note.sections)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.heading,
                                style: monoStyle(
                                  color: muted,
                                  fontSize: 10.5,
                                  letterSpacing: 0.7,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                section.body,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      color: ink,
                                      fontSize: 14.5,
                                      height: 1.68,
                                    ),
                              ),
                            ],
                          ),
                        ),

                      // Key Takeaways callout
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: calloutBg,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: borderColor, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'KEY TAKEAWAYS',
                              style: monoStyle(
                                color: accent,
                                fontSize: 10.5,
                                letterSpacing: 0.7,
                              ),
                            ),
                            const SizedBox(height: 10),
                            for (int i = 0; i < note.takeaways.length; i++)
                              Padding(
                                padding: EdgeInsets.only(
                                  bottom:
                                      i < note.takeaways.length - 1 ? 8 : 0,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '—',
                                      style: monoStyle(
                                        color: muted,
                                        fontSize: 12,
                                        height: 1.55,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        note.takeaways[i],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              color: ink.withValues(alpha: 0.9),
                                              fontSize: 13.5,
                                              height: 1.55,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: spaceSm),
                      Text(
                        note.tags.join('  ·  '),
                        style: monoStyle(color: muted, fontSize: 11.5),
                      ),
                      const SizedBox(height: spaceMd),
                      Divider(color: borderColor, height: 1),
                      const SizedBox(height: spaceSm),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: TextButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: Text(
                                'Close',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .copyWith(color: muted),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '03 / ENGINEERING NOTES',
          style: monoStyle(color: muted, fontSize: 11.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceXs),
        Text(
          'Architecture &\ntrade-off notes',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 34,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          'Short write-ups on security, release pipelines, and enterprise scoping from production mobile work.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: muted,
                fontSize: 14,
                height: 1.6,
              ),
        ),
      ],
    );

    final rightColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(color: borderColor, height: 1),
        for (final note in engineeringNotes) ...[
          _NoteRow(
            note: note,
            onOpen: () => _showNoteDialog(context, note),
          ),
          Divider(color: borderColor, height: 1),
        ],
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: spaceXl),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftColumn,
                const SizedBox(height: spaceMd),
                rightColumn,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 240, child: leftColumn),
                const SizedBox(width: 32),
                Expanded(child: rightColumn),
              ],
            ),
    );
  }
}

class _NoteRow extends StatefulWidget {
  const _NoteRow({
    required this.note,
    required this.onOpen,
  });

  final EngineeringNote note;
  final VoidCallback onOpen;

  @override
  State<_NoteRow> createState() => _NoteRowState();
}

class _NoteRowState extends State<_NoteRow> {
  bool _rowHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final hoverTint = isDark ? darkColor : lightSurfaceColor;
    final note = widget.note;

    return MouseRegion(
      onEnter: (_) => setState(() => _rowHovered = true),
      onExit: (_) => setState(() => _rowHovered = false),
      child: AnimatedContainer(
        duration: motionDuration(context, 160),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
        decoration: BoxDecoration(
          color: _rowHovered ? hoverTint : Colors.transparent,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        note.number,
                        style: monoStyle(
                          color: accent,
                          fontSize: 10.5,
                          letterSpacing: 0.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        ' · ${note.topic}',
                        style: monoStyle(
                          color: muted,
                          fontSize: 10.5,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  note.readTime,
                  style: monoStyle(color: muted, fontSize: 10.5),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _NoteTrigger(
              onTap: widget.onOpen,
              builder: (hovered, focused) => Text(
                note.title,
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: ink,
                      fontSize: isMobile ? 19 : 21,
                      height: 1.3,
                      decoration: (hovered || _rowHovered)
                          ? TextDecoration.underline
                          : TextDecoration.none,
                      decorationColor: accent,
                      decorationThickness: 1.5,
                    ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              note.summary,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: muted,
                    fontSize: 13.5,
                    height: 1.6,
                  ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  note.tags.join('  ·  '),
                  style: monoStyle(color: muted, fontSize: 11),
                ),
                _NoteTrigger(
                  onTap: widget.onOpen,
                  builder: (hovered, focused) => Text(
                    'Read note →',
                    style: monoStyle(
                      color: (hovered || _rowHovered) ? accent : ink,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ).copyWith(
                      decoration: hovered
                          ? TextDecoration.underline
                          : TextDecoration.none,
                      decorationColor: accent,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NoteTrigger extends StatefulWidget {
  const _NoteTrigger({
    required this.onTap,
    required this.builder,
  });

  final VoidCallback onTap;
  final Widget Function(bool hovered, bool focused) builder;

  @override
  State<_NoteTrigger> createState() => _NoteTriggerState();
}

class _NoteTriggerState extends State<_NoteTrigger> {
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
          child: widget.builder(_hovered, _focused),
        ),
      ),
    );
  }
}
