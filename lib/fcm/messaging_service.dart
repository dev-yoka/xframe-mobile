// TODO(phase-5): FCM via `firebase_messaging`.
//
// Per docs/ai-agent/02-architecture-proposal.md §3.4:
//   - On token refresh, POST /device-tokens to the agent.
//   - Payload: { run_id, conversation_id, type, summary_excerpt }.
//   - Foreground handler shows an in-app banner.
//   - Background tap routes to the conversation.
//
// iOS-specific setup: APNs, background mode `remote-notification`,
// notification entitlement, GoogleService-Info.plist in ios/Runner/.

class MessagingService {
  const MessagingService();
}
