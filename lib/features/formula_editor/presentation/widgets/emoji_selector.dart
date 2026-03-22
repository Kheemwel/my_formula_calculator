import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmojiSelector extends StatelessWidget {
  final String currentEmoji;
  final Function(String) onEmojiSelected;

  const EmojiSelector({
    super.key,
    required this.currentEmoji,
    required this.onEmojiSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await showModalBottomSheet(
          context: context,
          builder: (context) {
            return SizedBox(
              height: 350,
              child: EmojiPicker(
                onEmojiSelected: (category, emoji) {
                  onEmojiSelected(emoji.emoji);
                  context.pop();
                },
                config: Config(
                  height: 256,
                  checkPlatformCompatibility: true,
                  emojiViewConfig: EmojiViewConfig(
                    emojiSizeMax: 28 *
                        (foundation.defaultTargetPlatform == TargetPlatform.iOS
                            ? 1.2
                            : 1.0),
                  ),
                ),
              ),
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          shape: BoxShape.circle,
        ),
        child: Text(
          currentEmoji,
          style: const TextStyle(fontSize: 32),
        ),
      ),
    );
  }
}
