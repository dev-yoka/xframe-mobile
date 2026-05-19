/// Persisted state for offline outbox rows (`pending_*` tables).
enum OutboxRunState {
  pending('pending'),
  uploadingAttachments('uploading_attachments'),
  ready('ready'),
  sending('sending'),
  failed('failed'),
  exhausted('exhausted');

  const OutboxRunState(this.storageValue);

  final String storageValue;

  static OutboxRunState fromStorage(String value) {
    return OutboxRunState.values.firstWhere(
      (s) => s.storageValue == value,
      orElse: () => OutboxRunState.pending,
    );
  }
}

enum OutboxAttachmentState {
  pending('pending'),
  uploading('uploading'),
  ready('ready'),
  failed('failed');

  const OutboxAttachmentState(this.storageValue);

  final String storageValue;

  static OutboxAttachmentState fromStorage(String value) {
    return OutboxAttachmentState.values.firstWhere(
      (s) => s.storageValue == value,
      orElse: () => OutboxAttachmentState.pending,
    );
  }
}
