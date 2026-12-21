import 'package:material_ui/material_ui.dart';

import '../../../../res/constants.dart';

class DrawerImage extends StatelessWidget {
  const DrawerImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      padding: const EdgeInsets.all(defaultPadding / 6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: accentPrimary,
          boxShadow: [
            BoxShadow(
                color: accentPrimary.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 3)),
          ]),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(
            'assets/images/profile.jpg',
            fit: BoxFit.cover,
          )),
    );
  }
}
