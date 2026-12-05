class ActivityComment {
  final String id;
  final String postId;
  final String postMediaUrl;
  final String postAuthorName;
  final String commentText;
  final DateTime createdAt;

  const ActivityComment({
    required this.id,
    required this.postId,
    required this.postMediaUrl,
    required this.postAuthorName,
    required this.commentText,
    required this.createdAt,
  });
}
