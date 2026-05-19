import 'package:xframe_mobile/api/generated/xframe_agent/models.dart';
import 'package:xframe_mobile/db/drift_database.dart';

/// Rich demo content for UI/UX prototyping (pricing agent domain).
class ConversationFixtures {
  ConversationFixtures._();

  static const String convPricingReview = '01HXPRICINGREVIEW0001';
  static const String convCorridorMx = '01HXCORRIDORMX000002';
  static const String convApproval = '01HXAPPROVALQUEUE003';

  static List<CachedConversation> cachedConversations() =>
      List.unmodifiable(PrototypeStore.conversations);

  static String previewFor(String conversationId) =>
      PrototypeStore.previews[conversationId] ?? '';

  static ({Conversation conversation, List<AgentMessage> messages})
      detailFor(String conversationId) {
    final conv = PrototypeStore.conversations
        .firstWhere((c) => c.id == conversationId);
    final conversation = Conversation(
      id: conv.id,
      title: conv.title,
      isPinned: conv.isPinned,
      isArchived: conv.isArchived,
      updatedAt: conv.updatedAt,
    );
    final messages =
        List<AgentMessage>.from(PrototypeStore.messagesFor(conversationId));
    return (conversation: conversation, messages: messages);
  }

  static String simulatedAssistantReply(String userText) {
    final lower = userText.toLowerCase();
    if (lower.contains('mxn') || lower.contains('usd')) {
      return '''**MXN → USD corridor (indicative)**

| Field | Value |
| --- | --- |
| Mid rate | 0.0582 |
| Spread | 85 bps |
| All-in | **0.0577** |
| Fee | USD 2.50 |

This is a prototype response — rates are sample data for UI review only.''';
    }
    if (lower.contains('approve') || lower.contains('quote')) {
      return '''I found **3 quotes** awaiting approval:

1. **Q-1042** — MXN 250,000 → USD (spread 92 bps)
2. **Q-1038** — EUR 18,000 → GBP (within policy)
3. **Q-1031** — USD 50,000 → MXN (needs FX desk review)

Tap a quote in the **Quotes** tab to open the approval prototype.''';
    }
    return '''Thanks — I can help with corridor pricing, quote comparisons, and approval workflows.

Try asking about **MXN/USD rates** or **pending approvals** to see richer assistant formatting in this prototype.''';
  }

  static List<String> streamingChunks(String fullText) {
    final words = fullText.split(RegExp(r'\s+'));
    final chunks = <String>[];
  var buffer = '';
    for (var i = 0; i < words.length; i++) {
      buffer += '${words[i]} ';
      if (i % 3 == 2 || i == words.length - 1) {
        chunks.add(buffer);
        buffer = '';
      }
    }
    return chunks;
  }
}

/// Mutable in-memory store for prototype sessions (new chats, sends).
class PrototypeStore {
  PrototypeStore._();

  static final Map<String, String> previews = {
    ConversationFixtures.convPricingReview:
        'MXN/USD spread is within policy for this tier.',
    ConversationFixtures.convCorridorMx:
        'Updated corridor limits for Q2 — review attached.',
    ConversationFixtures.convApproval:
        'Q-1042 needs your approval before 5:00 PM.',
  };

  static final List<CachedConversation> conversations = [
    CachedConversation(
      id: ConversationFixtures.convPricingReview,
      title: 'Q2 pricing review',
      isPinned: true,
      isArchived: false,
      updatedAt: DateTime.utc(2026, 5, 18, 14, 32),
    ),
    CachedConversation(
      id: ConversationFixtures.convCorridorMx,
      title: 'MXN corridor update',
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.utc(2026, 5, 18, 11, 5),
    ),
    CachedConversation(
      id: ConversationFixtures.convApproval,
      title: 'Approval queue',
      isPinned: false,
      isArchived: false,
      updatedAt: DateTime.utc(2026, 5, 17, 16, 48),
    ),
  ];

  static final Map<String, List<AgentMessage>> _messages = {
    ConversationFixtures.convPricingReview: [
      _user(
        1,
        'What’s our all-in rate for MXN 500k to USD for tier-2 partners?',
        minutesAgo: 48,
      ),
      _assistant(
        2,
        '''Here’s the **indicative breakdown** for MXN 500,000 → USD:

- Mid: **0.0582**
- Spread: **85 bps** (within tier-2 band)
- All-in: **0.0577**
- Partner fee: USD 2.50

Want me to compare against last week’s quote?''',
        minutesAgo: 47,
      ),
      _user(3, 'Yes, and flag anything above 90 bps.', minutesAgo: 12),
      _assistant(
        4,
        'Compared to 12 May: spread was **88 bps** — you’re **3 bps inside** policy. No escalation needed.',
        minutesAgo: 11,
      ),
    ],
    ConversationFixtures.convCorridorMx: [
      _user(1, 'Summarize MXN corridor limit changes for ops.', minutesAgo: 180),
      _assistant(
        2,
        '''**MXN outbound** limits increased 12% for verified SMBs. Daily cap now **MXN 2.4M** with enhanced monitoring on first-time beneficiaries.''',
        minutesAgo: 178,
      ),
    ],
    ConversationFixtures.convApproval: [
      _user(1, 'What’s blocking quote Q-1042?', minutesAgo: 300),
      _assistant(
        2,
        'Spread is **92 bps** vs **90 bps** policy max for this segment. Approver: **You** (regional lead).',
        minutesAgo: 298,
      ),
    ],
  };

  static List<AgentMessage> messagesFor(String id) =>
      _messages.putIfAbsent(id, () => []);

  static void addConversation(CachedConversation row) {
    conversations.insert(0, row);
    previews[row.id] = 'New conversation';
    _messages[row.id] = [];
  }

  static void appendMessage(String conversationId, AgentMessage message) {
    messagesFor(conversationId).add(message);
    if (message.role == 'user') {
      previews[conversationId] = message.plainText;
    }
    final index = conversations.indexWhere((c) => c.id == conversationId);
    if (index >= 0) {
      final old = conversations[index];
      conversations[index] = CachedConversation(
        id: old.id,
        title: old.title,
        isPinned: old.isPinned,
        isArchived: old.isArchived,
        updatedAt: DateTime.now().toUtc(),
        payloadJson: old.payloadJson,
      );
    }
  }

  static AgentMessage _user(int seq, String text, {required int minutesAgo}) {
    return AgentMessage(
      id: 'u$seq-${minutesAgo}m',
      role: 'user',
      seq: seq,
      createdAt: DateTime.now().toUtc().subtract(Duration(minutes: minutesAgo)),
      content: [ContentBlock.textBlock(text)],
    );
  }

  static AgentMessage _assistant(int seq, String text, {required int minutesAgo}) {
    return AgentMessage(
      id: 'a$seq-${minutesAgo}m',
      role: 'assistant',
      seq: seq,
      createdAt: DateTime.now().toUtc().subtract(Duration(minutes: minutesAgo)),
      content: [ContentBlock.textBlock(text)],
    );
  }
}
