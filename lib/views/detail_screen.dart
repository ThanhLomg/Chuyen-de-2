// lib/views/detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final int articleId;

  const DetailScreen({Key? key, required this.articleId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lấy bài viết từ danh sách gốc để luôn đồng bộ trạng thái yêu thích
    final article = Provider.of<NewsProvider>(context).articles.firstWhere((a) => a.id == articleId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết bài viết'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(article.imageUrl, width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          article.title,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          article.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                          size: 30,
                        ),
                        onPressed: () {
                          Provider.of<NewsProvider>(context, listen: false).toggleFavorite(article.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(article.isFavorite ? 'Đã bỏ yêu thích' : 'Đã thêm vào yêu thích'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text('Ngày đăng: ${article.date}', style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 20),
                  Text(
                    article.description * 5, // Nhân 5 lần nội dung để thấy rõ phần text chi tiết dài
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}