import 'package:flutter_portfolio/res/constants.dart';
import 'package:material_ui/material_ui.dart';

class DrawerImage extends StatelessWidget {
  const DrawerImage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    return Container(
      height: 76,
      width: 76,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/profile.jpg',
          width: 76,
          height: 76,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
