import 'dart:typed_data';

enum CircleKind { friend, couple, group }

enum ReminderKind {
  plannedMeeting,
  timeSinceMeeting,
  anniversary,
  weeklyWriting,
  customEvent,
}

final class UserProfile {
  const UserProfile({required this.displayName, this.photo});

  final String displayName;
  final Uint8List? photo;
}

final class CircleSummary {
  const CircleSummary({
    required this.id,
    required this.name,
    required this.kind,
    required this.memberCount,
    required this.requiredMembers,
    required this.ownSealedPageCount,
    this.lastMeetingAt,
  });

  final String id;
  final String name;
  final CircleKind kind;
  final int memberCount;
  final int requiredMembers;
  final int ownSealedPageCount;
  final DateTime? lastMeetingAt;
}

final class SealedPageRecord {
  const SealedPageRecord({
    required this.id,
    required this.circleId,
    required this.authorFingerprint,
    required this.sealedAt,
    required this.encryptedPayload,
  });

  final String id;
  final String circleId;
  final String authorFingerprint;
  final DateTime sealedAt;
  final Uint8List encryptedPayload;
}

final class OpenedPage {
  const OpenedPage({
    required this.id,
    required this.circleId,
    required this.authorFingerprint,
    required this.sealedAt,
    required this.text,
    this.photo,
  });

  final String id;
  final String circleId;
  final String authorFingerprint;
  final DateTime sealedAt;
  final String text;
  final Uint8List? photo;
}

final class ReminderPreference {
  const ReminderPreference({
    required this.kind,
    required this.enabled,
    this.scheduledAt,
    this.repeatDays,
    this.customName,
  });

  final ReminderKind kind;
  final bool enabled;
  final DateTime? scheduledAt;
  final int? repeatDays;
  final String? customName;
}

final class MeetingSnapshot {
  const MeetingSnapshot({
    required this.circleId,
    required this.presentMemberCount,
    required this.requiredMemberCount,
    required this.holdProgress,
    required this.isHolding,
  });

  final String circleId;
  final int presentMemberCount;
  final int requiredMemberCount;
  final double holdProgress;
  final bool isHolding;
}

abstract interface class DiaryRepository {
  Future<UserProfile?> loadProfile();

  Future<void> saveProfile(UserProfile profile);

  Stream<List<CircleSummary>> watchCircles();

  Future<CircleSummary> createCircle({
    required String name,
    required CircleKind kind,
    required int memberCount,
  });

  Future<String> createInvite(String circleId);

  Future<void> joinCircle(String invitePayload);

  Future<void> leaveCircle(String circleId);

  Future<void> blockCircle(String circleId);

  Stream<List<SealedPageRecord>> watchSealedPages(String circleId);

  Future<void> saveSealedPage(SealedPageRecord page);

  Future<void> deleteSealedPage(String pageId);

  Stream<List<ReminderPreference>> watchReminders();

  Future<void> saveReminders(List<ReminderPreference> reminders);
}

abstract interface class PageSecurity {
  Future<Uint8List> sealPage({
    required String circleId,
    required String text,
    Uint8List? photo,
  });
}

abstract interface class MeetingService {
  Stream<MeetingSnapshot> watch(String circleId);

  Future<void> begin(String circleId);

  Future<void> setHolding(String circleId, bool isHolding);

  Future<void> complete(String circleId);

  Future<OpenedPage?> revealNext(String circleId);
}

abstract interface class BackupService {
  Future<Uint8List> exportBackup(String passphrase);

  Future<void> restoreBackup({
    required Uint8List encryptedBackup,
    required String passphrase,
  });
}

final class AppDependencies {
  const AppDependencies({
    required this.diary,
    required this.pageSecurity,
    required this.meeting,
    required this.backup,
  });

  final DiaryRepository diary;
  final PageSecurity pageSecurity;
  final MeetingService meeting;
  final BackupService backup;
}
