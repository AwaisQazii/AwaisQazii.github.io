import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactIcon extends StatelessWidget {
  const ContactIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    return Row(
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: IconButton(
            tooltip: 'LinkedIn',
            onPressed: () =>
                launchUrl(Uri.parse('https://www.linkedin.com/in/awais-qazii')),
            icon: SvgPicture.asset(
              'assets/icons/linkedin.svg',
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(muted, BlendMode.srcIn),
            ),
          ),
        ),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: IconButton(
            tooltip: 'GitHub',
            onPressed: () =>
                launchUrl(Uri.parse('https://github.com/AwaisQazii')),
            icon: SvgPicture.asset(
              'assets/icons/github.svg',
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(muted, BlendMode.srcIn),
            ),
          ),
        ),
      ],
    );
  }
}
