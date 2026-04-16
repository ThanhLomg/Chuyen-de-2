// lib/models/article.dart
class Article {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String date;
  bool isFavorite;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
    this.isFavorite = false,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      // Gnews không có id, ta dùng hashCode của url (duy nhất) để làm id giả lập
      id: json['url']?.hashCode ?? DateTime.now().millisecondsSinceEpoch,
      title: json['title'] ?? 'Không có tiêu đề',
      description: json['description'] ?? 'Không có mô tả',
      // Lấy ảnh thật từ API, nếu bài báo không có ảnh thì gán ảnh mặc định
      imageUrl: json['image'] ?? 'https://picsum.photos/400/200',
      // Xử lý cắt chuỗi ngày tháng (VD: 2024-03-20T10:00:00Z -> 2024-03-20)
      date: json['publishedAt'] != null
          ? json['publishedAt'].toString().split('T')[0]
          : 'Không rõ ngày',
    );
  }
}