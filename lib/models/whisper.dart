/// Một "lời thì thầm".
///
/// Ánh xạ tới đối tượng `post` của jsonplaceholder:
///   userId -> người gửi ẩn danh
///   title  -> tâm trạng / chủ đề
///   body   -> nội dung thì thầm
class Whisper {
  final int id;
  final int userId;
  final String title;
  final String body;

  const Whisper({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory Whisper.fromJson(Map<String, dynamic> json) {
    return Whisper(
      id: (json['id'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String? ?? '').trim(),
      body: (json['body'] as String? ?? '').trim(),
    );
  }

  /// Body gửi lên server khi POST tạo whisper mới.
  Map<String, dynamic> toJson() => {
        'userId': userId,
        'title': title,
        'body': body,
      };
}
