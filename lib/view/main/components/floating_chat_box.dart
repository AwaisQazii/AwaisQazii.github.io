import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../res/constants.dart';

class FloatingChatBox extends StatefulWidget {
  const FloatingChatBox({super.key});

  @override
  State<FloatingChatBox> createState() => _FloatingChatBoxState();
}

class _FloatingChatBoxState extends State<FloatingChatBox> {
  static const String _email = 'awaisqazi6391@gmail.com';
  static const String _subject =
      'Business Inquiry — Software Engineering & Consulting';

  final TextEditingController _messageController = TextEditingController();
  bool _isOpen = false;
  bool _showEmptyHint = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendToEmail() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) {
      setState(() => _showEmptyHint = true);
      return;
    }
    setState(() => _showEmptyHint = false);

    final query =
        'subject=${Uri.encodeComponent(_subject)}&body=${Uri.encodeComponent(text)}';
    final uri = Uri(
      scheme: 'mailto',
      path: _email,
      query: query,
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final panelWidth = screenWidth < 400 ? screenWidth - 32 : 340.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_isOpen)
          Container(
            width: panelWidth,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: isDark ? darkColor : lightSurfaceColor,
              border: Border.all(
                color: isDark ? darkBorderColor : lightBorderColor,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.14),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(17),
                    ),
                    color: isDark ? secondaryColor : primaryColor,
                    border: Border(
                      bottom: BorderSide(
                        color: isDark ? darkBorderColor : lightBorderColor,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: accentSecondary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Message Owais',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall!
                                  .copyWith(
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isDark ? darkTextColor : lightTextColor,
                                  ),
                            ),
                            Text(
                              'Continues directly via email',
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark
                                    ? bodyTextColor
                                    : lightMutedTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _isOpen = false),
                        icon: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: isDark ? bodyTextColor : lightMutedTextColor,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),

                // Greeting + Input
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: isDark ? secondaryColor : primaryColor,
                          border: Border.all(
                            color: isDark ? darkBorderColor : lightBorderColor,
                          ),
                        ),
                        child: Text(
                          'Hi! Share a brief overview of your project, role, or question — clicking Send will open your email pre-filled with your message.',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.5,
                            color: isDark
                                ? darkTextColor.withValues(alpha: 0.9)
                                : lightTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _messageController,
                        minLines: 3,
                        maxLines: 5,
                        onChanged: (_) {
                          if (_showEmptyHint) {
                            setState(() => _showEmptyHint = false);
                          }
                        },
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? darkTextColor : lightTextColor,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Write your message here...',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color:
                                isDark ? bodyTextColor : lightMutedTextColor,
                          ),
                          filled: true,
                          fillColor: isDark ? bgColor : primaryColor,
                          contentPadding: const EdgeInsets.all(12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color:
                                  isDark ? darkBorderColor : lightBorderColor,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _showEmptyHint
                                  ? Colors.redAccent
                                  : (isDark
                                      ? darkBorderColor
                                      : lightBorderColor),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: accentSecondary,
                              width: 1.2,
                            ),
                          ),
                        ),
                      ),
                      if (_showEmptyHint) ...[
                        const SizedBox(height: 6),
                        const Text(
                          'Please type a message before sending.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _sendToEmail,
                          icon: const Icon(Icons.send_rounded, size: 16),
                          label: const Text('Send via Email'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark
                                ? accentPrimary
                                : accentPrimaryLightMode,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

        // Floating launcher button
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => setState(() => _isOpen = !_isOpen),
            borderRadius: BorderRadius.circular(28),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                color: isDark ? accentPrimary : accentPrimaryLightMode,
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? accentPrimary : accentPrimaryLightMode)
                        .withValues(alpha: isDark ? 0.38 : 0.24),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isOpen
                        ? Icons.close_rounded
                        : Icons.chat_bubble_outline_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _isOpen ? 'Close' : 'Chat',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
