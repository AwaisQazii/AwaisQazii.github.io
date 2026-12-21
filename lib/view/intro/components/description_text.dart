import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';

class AnimatedDescriptionText extends StatelessWidget {
  const AnimatedDescriptionText(
      {super.key, required this.start, required this.end});

  final double start;
  final double end;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final highlight = isDark ? darkTextColor : lightTextColor;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 560),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: start, end: end),
        duration: const Duration(milliseconds: 200),
        builder: (context, value, child) {
          return RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: muted,
                    fontSize: value,
                    height: 1.65,
                  ),
              children: [
                const TextSpan(text: 'Architecting '),
                TextSpan(
                  text: 'next-generation mobile, web, and AI-powered products',
                  style: TextStyle(
                    color: highlight,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const TextSpan(
                  text:
                      ' engineered for speed and scale. From high-trust FinTech platforms and enterprise ecosystems to custom APIs and intelligent chatbots—turning ambitious visions into resilient software.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<dynamic> showMobilePulseDialog(BuildContext context) {
    return showAdaptiveDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          content: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/image.png',
                  height: 200,
                  width: 300,
                ),
                const Text(
                  'Welcome to Mobile Pulse, your premier destination for cutting-edge mobile app solutions. As a dynamic startup, we specialize in crafting bespoke mobile applications tailored to your unique needs. With a passionate team of developers and designers, we\'re committed to delivering innovative solutions that propel your business forward in the digital landscape. (We\'re coming soon)',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
