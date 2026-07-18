import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../widgets/chat_bubble.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const _ChatHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                child: Column(
                  children: [
                    for (final message in _messages) ...[
                      ChatBubble(message: message),
                      const SizedBox(height: 14),
                    ],
                    const _TypingIndicator(),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.gray5))),
              child: const _SuggestionsRow(),
            ),
            const _ChatInputBar(),
          ],
        ),
      ),
    );
  }
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.gray5)),
      ),
      child: Row(
        children: [
          const BotAvatar(size: 44, borderRadius: 16, iconSize: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Fixify AI', style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle)),
                    const SizedBox(width: 5),
                    Text(
                      'Online · Always available',
                      style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.green),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz_rounded, size: 20, color: AppColors.gray4),
        ],
      ),
    );
  }
}

const _messages = [
  ChatMessage(
    MessageRole.ai,
    "Hi Armeen! I'm Fixify AI. I can help you submit complaints, check complaint status, "
    'answer society queries, and more. What can I help you with today?',
  ),
  ChatMessage(MessageRole.user, 'What is the status of my water complaint?'),
  ChatMessage(
    MessageRole.ai,
    'Your complaint #C-1042 (Water Supply · Block A) is currently **In Progress**\n\n'
    "A plumbing team was assigned on Oct 18 at 10:00 AM. Expected resolution is within 24 "
    "hours. You'll receive a push notification when it's resolved.",
  ),
  ChatMessage(MessageRole.user, 'How do I submit a new complaint?'),
  ChatMessage(
    MessageRole.ai,
    'To submit a complaint:\n1. Tap **Report** in the bottom nav\n2. Select the issue '
    'category\n3. Add a photo and description\n4. Confirm your GPS location\n5. Tap '
    '**Submit**\n\nAI will classify and route it automatically in under 30 seconds.',
  ),
];

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const BotAvatar(size: 30, borderRadius: 10, iconSize: 14),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.gray6,
            border: Border.all(color: AppColors.gray5),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomRight: Radius.circular(18),
              bottomLeft: Radius.circular(4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(color: AppColors.gray4.withValues(alpha: 0.6 + i * 0.2), shape: BoxShape.circle),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

const _suggestions = ['My complaint status', 'Report an issue', 'Society rules', 'Upcoming events', 'Contact admin'];

class _SuggestionsRow extends StatelessWidget {
  const _SuggestionsRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _suggestions.length,
        separatorBuilder: (context, index) => const SizedBox(width: 7),
        itemBuilder: (context, index) => _SuggestionChip(label: _suggestions[index]),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0x33 / 0xFF)),
      ),
      child: Text(label, style: AppTextStyles.metaText.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
    );
  }
}

class _ChatInputBar extends StatelessWidget {
  const _ChatInputBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.gray6,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.gray5, width: 1.5),
              ),
              child: Row(
                children: [
                  const Icon(Icons.chat_bubble_outline_rounded, size: 15, color: AppColors.gray4),
                  const SizedBox(width: 8),
                  Text('Ask Fixify AI anything…', style: AppTextStyles.bodyXs.copyWith(color: AppColors.gray4)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.purple]),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.send_rounded, size: 18, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
