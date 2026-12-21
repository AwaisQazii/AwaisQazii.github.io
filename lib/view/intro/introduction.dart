import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/responsive.dart';
import 'package:flutter_portfolio/view/intro/components/intro_body.dart';
import 'package:flutter_portfolio/view/intro/components/side_menu_button.dart';
import 'package:flutter_portfolio/view/intro/components/social_media_list.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    if (!isDesktop) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isLargeMobile(context)
              ? defaultPadding
              : defaultPadding * 2,
          vertical: defaultPadding,
        ),
        child: const IntroBody(),
      );
    }

    final screenHeight = MediaQuery.sizeOf(context).height;
    final heroHeight = (screenHeight - 130).clamp(560.0, 900.0);
    return SizedBox(
      height: heroHeight,
      child: Row(
        children: [
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.01,
          ),
          MenuButton(
            onTap: () => Scaffold.of(context).openDrawer(),
          ),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.02,
          ),
          const SocialMediaIconList(),
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.07,
          ),
          const Expanded(
            child: IntroBody(),
          ),
        ],
      ),
    );
  }
}



