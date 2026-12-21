import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../res/constants.dart';
import '../../view model/responsive.dart';

class ContactView extends StatefulWidget {
  const ContactView({super.key});

  @override
  State<ContactView> createState() => _ContactViewState();
}

class _ContactViewState extends State<ContactView> {
  static const String _email = 'awaisqazi6391@gmail.com';
  static const String _phoneDisplay = '+92 318 0215289';
  static const String _whatsappUrl = 'https://wa.me/923180215289';
  static const String _linkedinUrl = 'https://www.linkedin.com/in/awais-qazii';
  static const String _githubUrl = 'https://github.com/AwaisQazii';

  bool _emailCopied = false;

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: _email));
    if (!mounted) return;
    setState(() => _emailCopied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Email copied to clipboard: $_email'),
        duration: Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _emailCopied = false);
      }
    });
  }

  Future<void> _launchEmail() async {
    const subject = 'Business Inquiry — Software Engineering & Consulting';
    final uri = Uri(
      scheme: 'mailto',
      path: _email,
      query: 'subject=${Uri.encodeComponent(subject)}',
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isLargeMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? defaultPadding : defaultPadding * 2,
        vertical: defaultPadding * 2.5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const TitleText(prefix: 'Get In', title: 'Touch'),
          const SizedBox(height: defaultPadding),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Text(
              'Available for freelance projects, consulting, and senior leadership '
              'opportunities. Prefer email for formal inquiries or reach out on LinkedIn or WhatsApp.',
              textAlign: TextAlign.center,
              style: TextStyle(color: textColor, height: 1.6, fontSize: 15),
            ),
          ),
          const SizedBox(height: defaultPadding * 2),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(
                isMobile ? defaultPadding * 1.2 : defaultPadding * 2,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                color: isDark ? darkColor : lightSurfaceColor,
                border: Border.all(
                  color: isDark ? darkBorderColor : lightBorderColor,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? accentPrimary : Colors.black)
                        .withValues(alpha: isDark ? 0.16 : 0.06),
                    blurRadius: 28,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Primary Email Block
                  Container(
                    padding: const EdgeInsets.all(defaultPadding),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: isDark
                          ? secondaryColor
                          : primaryColor,
                      border: Border.all(
                        color: isDark ? darkBorderColor : lightBorderColor,
                      ),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: defaultPadding,
                      runSpacing: defaultPadding,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: accentPrimary.withValues(alpha: 0.14),
                              ),
                              child: Icon(
                                Icons.email_outlined,
                                color: isDark ? accentSecondary : accentPrimary,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'DIRECT EMAIL (PREFERRED)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.1,
                                    color: isDark
                                        ? accentSecondary
                                        : accentPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                SelectableText(
                                  _email,
                                  style: TextStyle(
                                    fontSize: isMobile ? 14 : 17,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? darkTextColor
                                        : lightTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _launchEmail,
                              icon: const Icon(Icons.send_rounded, size: 16),
                              label: const Text('Send Email'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark
                                    ? accentPrimary
                                    : accentPrimaryLightMode,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: _copyEmail,
                              icon: Icon(
                                _emailCopied
                                    ? Icons.check_rounded
                                    : Icons.copy_rounded,
                                size: 16,
                                color: _emailCopied
                                    ? accentSecondary
                                    : (isDark
                                        ? darkTextColor
                                        : lightTextColor),
                              ),
                              label: Text(
                                _emailCopied ? 'Copied!' : 'Copy Email',
                                style: TextStyle(
                                  color: _emailCopied
                                      ? accentSecondary
                                      : (isDark
                                          ? darkTextColor
                                          : lightTextColor),
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: _emailCopied
                                      ? accentSecondary
                                      : (isDark
                                          ? darkBorderColor
                                          : lightBorderColor),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: defaultPadding * 1.4),
                  // Secondary quick channels
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: defaultPadding,
                    runSpacing: defaultPadding * 0.75,
                    children: [
                      _QuickContactChip(
                        icon: FontAwesomeIcons.linkedin,
                        label: 'LinkedIn',
                        sublabel: 'Connect professionally',
                        accentColor: accentBlue,
                        onTap: () => launchUrl(Uri.parse(_linkedinUrl)),
                      ),
                      _QuickContactChip(
                        icon: FontAwesomeIcons.github,
                        label: 'GitHub',
                        sublabel: '@AwaisQazii',
                        accentColor: isDark ? darkTextColor : lightTextColor,
                        onTap: () => launchUrl(Uri.parse(_githubUrl)),
                      ),
                      _QuickContactChip(
                        icon: FontAwesomeIcons.whatsapp,
                        label: 'WhatsApp',
                        sublabel: _phoneDisplay,
                        accentColor: const Color(0xFF22C55E),
                        onTap: () => launchUrl(Uri.parse(_whatsappUrl)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: defaultPadding * 2.5),
          Text(
            '© 2026 Owais Ahmed • Senior Flutter Developer',
            style: TextStyle(
              fontSize: 12.5,
              color: isDark ? Colors.grey : Colors.black54,
            ),
          ),
          const SizedBox(height: defaultPadding),
        ],
      ),
    );
  }
}

class _QuickContactChip extends StatefulWidget {
  const _QuickContactChip({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.accentColor,
    required this.onTap,
  });

  final FaIconData icon;
  final String label;
  final String sublabel;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  State<_QuickContactChip> createState() => _QuickContactChipState();
}

class _QuickContactChipState extends State<_QuickContactChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _hover
                  ? accentSecondary
                  : (isDark ? darkBorderColor : lightBorderColor),
            ),
            color: isDark
                ? (_hover ? secondaryColor : darkColor)
                : (_hover ? primaryColor : lightSurfaceColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(widget.icon, color: widget.accentColor, size: 18),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    widget.sublabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isDark ? Colors.grey : Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
