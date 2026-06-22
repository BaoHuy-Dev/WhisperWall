/// Một "tiếng vọng" (phản hồi cho lời thì thầm).
///
/// Ánh xạ tới đối tượng `comment` của jsonplaceholder.
class Echo {
  final int id;
  final int postId;
  final String name;
  final String email;
  final String body;

  const Echo({
    required this.id,
    required this.postId,
    required this.name,
    required this.email,
    required this.body,
  });

  factory Echo.fromJson(Map<String, dynamic> json) {
    return Echo(
      id: (json['id'] as num?)?.toInt() ?? 0,
      postId: (json['postId'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String? ?? '').trim(),
      email: (json['email'] as String? ?? '').trim(),
      body: (json['body'] as String? ?? '').trim(),
    );
  }
}
