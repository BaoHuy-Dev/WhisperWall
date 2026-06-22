// Một vài hàm tiện ích nhỏ về xử lý chuỗi.

/// Viết hoa chữ cái đầu của chuỗi.
String capitalize(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return '';
  return trimmed[0].toUpperCase() + trimmed.substring(1);
}

/// Ký tự đầu (in hoa) của chuỗi, dùng làm chữ trên avatar.
String firstLetter(String text) {
  final trimmed = text.trim();
  if (trimmed.isEmpty) return '?';
  return trimmed[0].toUpperCase();
}
