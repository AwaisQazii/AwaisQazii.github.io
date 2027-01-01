import 'package:flutter/services.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view/zip_game/zip_game_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactView extends StatefulWidget {
  const ContactView({super.key});

  @override
  State<ContactView> createState() => _ContactViewState();
}

class _ContactViewState extends State<ContactView> {
  static const String _email = 'awaisqazi6391@gmail.com';
  static const String _subject =
      'Business Inquiry — Software Engineering & Consulting';
  static const String _phoneDisplay = '+92 318 0215289';
  static const String _whatsappUrl = 'https://wa.me/923180215289';
  static const String _linkedinUrl = 'https://www.linkedin.com/in/awais-qazii';
  static const String _githubUrl = 'https://github.com/AwaisQazii';

  final TextEditingController _messageController = TextEditingController();
  bool _emailCopied = false;
  bool _showEmptyHint = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: _email));
    if (!mounted) return;
    setState(() => _emailCopied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied $_email'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _emailCopied = false);
      }
    });
  }

  Future<void> _openMail({String? body}) async {
    final trimmed = body?.trim() ?? '';
    final query = trimmed.isNotEmpty
        ? 'subject=${Uri.encodeComponent(_subject)}&body=${Uri.encodeComponent(trimmed)}'
        : 'subject=${Uri.encodeComponent(_subject)}';
    final uri = Uri(scheme: 'mailto', path: _email, query: query);
    await launchUrl(uri);
  }

  Future<void> _submitMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) {
      setState(() => _showEmptyHint = true);
      return;
    }
    setState(() => _showEmptyHint = false);
    await _openMail(body: text);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final surface = isDark ? darkColor : lightSecondarySurface;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '06 / CONTACT',
          style: monoStyle(color: muted, fontSize: 11.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceXs),
        Text(
          'Let\'s talk about\nyour product',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 34,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          'Email is best for formal project briefs, SOWs, or senior engineering roles. I usually reply within one business day.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: muted,
                fontSize: 14,
                height: 1.65,
              ),
        ),
        const SizedBox(height: spaceMd),

        // Direct email + copy action
        Text(
          'DIRECT EMAIL',
          style: monoStyle(color: muted, fontSize: 10.5, letterSpacing: 0.6),
        ),
        const SizedBox(height: 6),
        Text(
          _email,
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: ink,
                fontSize: 16,
              ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _InlineContactLink(
              label: _emailCopied ? 'Copied ✓' : 'Copy email',
              active: _emailCopied,
              onTap: _copyEmail,
            ),
            _InlineContactLink(
              label: 'Open mail app ↗',
              onTap: () => _openMail(),
            ),
          ],
        ),
        const SizedBox(height: spaceMd),
        Divider(color: borderColor, height: 1),
        const SizedBox(height: spaceSm),

        // Secondary channels
        _ChannelRow(
          label: 'LinkedIn',
          value: 'in/awais-qazii',
          onTap: () => launchUrl(Uri.parse(_linkedinUrl)),
        ),
        _ChannelRow(
          label: 'GitHub',
          value: '@AwaisQazii',
          onTap: () => launchUrl(Uri.parse(_githubUrl)),
        ),
        _ChannelRow(
          label: 'WhatsApp',
          value: _phoneDisplay,
          onTap: () => launchUrl(Uri.parse(_whatsappUrl)),
        ),
      ],
    );

    final rightColumn = Container(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SEND A QUICK NOTE',
            style: monoStyle(color: muted, fontSize: 10.5, letterSpacing: 0.7),
          ),
          const SizedBox(height: 8),
          Text(
            'Draft a brief overview below — continuing opens your email client pre-filled with this message.',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: muted,
                  fontSize: 13,
                  height: 1.55,
                ),
          ),
          const SizedBox(height: spaceSm),
          TextField(
            controller: _messageController,
            minLines: 5,
            maxLines: 8,
            onChanged: (_) {
              if (_showEmptyHint) {
                setState(() => _showEmptyHint = false);
              }
            },
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: ink,
                  fontSize: 14,
                  height: 1.55,
                ),
            decoration: InputDecoration(
              hintText:
                  'Share the problem you\'re solving, timeline, or role details...',
              hintStyle: TextStyle(color: muted, fontSize: 13.5),
              filled: true,
              fillColor: isDark ? bgColor : primaryColor,
              contentPadding: const EdgeInsets.all(14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: _showEmptyHint ? Colors.redAccent : borderColor,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: accent, width: 1.3),
              ),
            ),
          ),
          if (_showEmptyHint) ...[
            const SizedBox(height: 8),
            Text(
              'Please add a short note before continuing.',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Colors.redAccent,
                    fontSize: 12,
                  ),
            ),
          ],
          const SizedBox(height: spaceSm),
          SizedBox(
            width: double.infinity,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: ElevatedButton.icon(
                onPressed: _submitMessage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ink,
                  foregroundColor: isDark ? bgColor : primaryColor,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                iconAlignment: IconAlignment.end,
                icon: const Icon(Icons.arrow_outward_rounded, size: 15),
                label: const Text(
                  'Continue in Email',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.only(top: spaceXl, bottom: spaceLg),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isMobile) ...[
            leftColumn,
            const SizedBox(height: spaceMd),
            rightColumn,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: leftColumn),
                const SizedBox(width: 48),
                Expanded(flex: 6, child: rightColumn),
              ],
            ),
          const SizedBox(height: spaceXl),
          Divider(color: borderColor, height: 1),
          const SizedBox(height: spaceMd),
          _ZipPlaygroundStrip(
            onPlay: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ZipGameScreen()),
            ),
          ),
          const SizedBox(height: spaceMd),
          Divider(color: borderColor, height: 1),
          const SizedBox(height: spaceMd),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 8,
            children: [
              Text(
                '© ${DateTime.now().year} Owais Ahmed',
                style: monoStyle(color: muted, fontSize: 11.5),
              ),
              Text(
                'Built with Flutter Web',
                style: monoStyle(color: muted, fontSize: 11.5),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InlineContactLink extends StatefulWidget {
  const _InlineContactLink({
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  State<_InlineContactLink> createState() => _InlineContactLinkState();
}

class _InlineContactLinkState extends State<_InlineContactLink> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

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
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: monoStyle(
              fontSize: 12,
              color: (widget.active || _hovered) ? accent : muted,
            ).copyWith(
              decoration:
                  _hovered ? TextDecoration.underline : TextDecoration.none,
              decorationColor: accent,
            ),
          ),
        ),
      ),
    );
  }
}

class _ChannelRow extends StatefulWidget {
  const _ChannelRow({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  State<_ChannelRow> createState() => _ChannelRowState();
}

class _ChannelRowState extends State<_ChannelRow> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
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
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 90,
                child: Text(
                  widget.label,
                  style: monoStyle(color: muted, fontSize: 11.5),
                ),
              ),
              Expanded(
                child: Text(
                  widget.value,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: _hovered ? accent : ink,
                        fontSize: 13.5,
                        decoration: _hovered
                            ? TextDecoration.underline
                            : TextDecoration.none,
                        decorationColor: accent,
                      ),
                ),
              ),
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

class _ZipPlaygroundStrip extends StatefulWidget {
  const _ZipPlaygroundStrip({required this.onPlay});

  final VoidCallback onPlay;

  @override
  State<_ZipPlaygroundStrip> createState() => _ZipPlaygroundStripState();
}

class _ZipPlaygroundStripState extends State<_ZipPlaygroundStrip> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.sizeOf(context).width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    final infoColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '07 / PLAYGROUND',
          style: monoStyle(color: accent, fontSize: 10.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: 6),
        Text(
          'Zip — Number Path Puzzle',
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: ink,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'A tactile 5×5 / 6×6 / 7×7 Hamiltonian path puzzle with drag & keyboard controls, built natively in Flutter.',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: muted,
                fontSize: 13.5,
                height: 1.5,
              ),
        ),
      ],
    );

    final playButton = FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onPlay(),
        ),
      },
      child: GestureDetector(
        onTap: widget.onPlay,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: AnimatedContainer(
            duration: motionDuration(context, 150),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: _hovered
                  ? accent
                  : (isDark ? darkColor : lightSecondarySurface),
              border: Border.all(
                color: _hovered ? accent : borderColor,
                width: 1,
              ),
            ),
            child: Text(
              'Play Zip →',
              style: monoStyle(
                color: _hovered
                    ? (isDark ? const Color(0xFF0A0F0D) : const Color(0xFFFAF9F6))
                    : ink,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          infoColumn,
          const SizedBox(height: 14),
          playButton,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: infoColumn),
        const SizedBox(width: 24),
        playButton,
      ],
    );
  }
}
