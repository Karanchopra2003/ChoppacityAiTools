import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter/services.dart';

class ChatMessageTile extends StatelessWidget {
  const ChatMessageTile({
    super.key,
    required this.message,
    required this.isUser,
    this.status = 'completed',
    this.onRetry,
    this.onRegenerate,
  });

  final String message;
  final bool isUser;
  final String status;
  final VoidCallback? onRetry;
  final VoidCallback? onRegenerate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: colors.primaryContainer,
              child: Icon(
                Icons.smart_toy_outlined,
                size: 18,
                color: colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isUser
                        ? colors.primary
                        : colors.surfaceContainerHigh,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(isUser ? 16 : 0),
                      bottomRight: Radius.circular(isUser ? 0 : 16),
                    ),
                  ),
                  child: isUser
                      ? Text(
                          message,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onPrimary,
                          ),
                        )
                      : MarkdownBody(
                          data: message,
                          selectable: true,
                          styleSheet: MarkdownStyleSheet.fromTheme(theme)
                              .copyWith(
                                p: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurface,
                                ),
                                h1: theme.textTheme.titleLarge?.copyWith(
                                  color: colors.onSurface,
                                ),
                                h2: theme.textTheme.titleMedium?.copyWith(
                                  color: colors.onSurface,
                                ),
                                h3: theme.textTheme.titleSmall?.copyWith(
                                  color: colors.onSurface,
                                ),
                                strong: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                                code: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurface,
                                  backgroundColor: colors.surface,
                                ),
                              ),
                        ),
                ),

                if (!isUser && status == 'interrupted')
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      'Response interrupted',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),

                if (!isUser)
                  Wrap(
                    spacing: 4,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: message));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Message copied'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_outlined, size: 16),
                        label: const Text('Copy'),
                      ),
                      if (onRetry != null)
                        TextButton.icon(
                          onPressed: onRetry,
                          icon: const Icon(Icons.refresh, size: 16),
                          label: const Text('Retry'),
                        ),
                      if (onRegenerate != null)
                        TextButton.icon(
                          onPressed: onRegenerate,
                          icon: const Icon(Icons.replay, size: 16),
                          label: const Text('Regenerate'),
                        ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: 32),
        ],
      ),
    );
  }
}
