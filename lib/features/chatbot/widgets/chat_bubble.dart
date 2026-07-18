import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

enum MessageRole { ai, user }

class ChatMessage {
  const ChatMessage(this.role, this.text);

  final MessageRole role;
  final String text;
}

class BotAvatar extends StatelessWidget {
  const BotAvatar({super.key, required this.size, required this.borderRadius, required this.iconSize});

  final double size;
  final double borderRadius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.purple]),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Icon(Icons.smart_toy_rounded, size: iconSize, color: Colors.white),
    );
  }
}

List<TextSpan> _parseBoldSegments(String text, TextStyle baseStyle) {
  final spans = <TextSpan>[];
  final pattern = RegExp(r'\*\*(.*?)\*\*');
  var lastEnd = 0;
  for (final match in pattern.allMatches(text)) {
    if (match.start > lastEnd) {
      spans.add(TextSpan(text: text.substring(lastEnd, match.start), style: baseStyle));
    }
    spans.add(TextSpan(text: match.group(1), style: baseStyle.copyWith(fontWeight: FontWeight.w700)));
    lastEnd = match.end;
  }
  if (lastEnd < text.length) {
    spans.add(TextSpan(text: text.substring(lastEnd), style: baseStyle));
  }
  return spans;
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == MessageRole.user;
    final baseStyle = AppTextStyles.bodyXs.copyWith(height: 1.6, color: isUser ? Colors.white : AppColors.gray1);
    final lines = message.text.split('\n');

    return Row(
      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isUser) ...[
          const BotAvatar(size: 30, borderRadius: 10, iconSize: 14),
          const SizedBox(width: 8),
        ],
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: BoxDecoration(
                  gradient: isUser
                      ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.purple])
                      : null,
                  color: isUser ? null : AppColors.gray6,
                  border: isUser ? null : Border.all(color: AppColors.gray5),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(18),
                    topRight: const Radius.circular(18),
                    bottomLeft: Radius.circular(isUser ? 18 : 4),
                    bottomRight: Radius.circular(isUser ? 4 : 18),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < lines.length; i++)
                      Padding(
                        padding: EdgeInsets.only(bottom: i < lines.length - 1 ? 4 : 0),
                        child: Text.rich(TextSpan(children: _parseBoldSegments(lines[i], baseStyle))),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  '${isUser ? 'You' : 'Fixify AI'} · just now',
                  style: AppTextStyles.tileLabel.copyWith(fontWeight: FontWeight.w400, color: AppColors.gray4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
