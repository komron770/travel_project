/// Saqlangan fayl uchun record turi.
typedef DocumentFile = ({String name, String meta, String type});

sealed class DocumentState {
  const DocumentState();
}

final class DocumentLoading extends DocumentState {
  const DocumentLoading();
}

final class DocumentLoaded extends DocumentState {
  const DocumentLoaded({
    required this.title,
    required this.intro,
    required this.permissionTitle,
    required this.permissionSubtitle,
    required this.permissionStatus,
    required this.savedTitle,
    required this.savedCount,
    required this.files,
  });

  final String title;
  final String intro;
  final String permissionTitle;
  final String permissionSubtitle;
  final String permissionStatus;
  final String savedTitle;
  final String savedCount;
  final List<DocumentFile> files;
}
