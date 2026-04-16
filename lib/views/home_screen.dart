// lib/views/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'shimmer_loading.dart'; // Import hiệu ứng vừa tạo
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final newsProvider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin Tức 24h', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Thanh tìm kiếm
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              onChanged: (value) => newsProvider.search(value),
              decoration: InputDecoration(
                hintText: 'Tìm kiếm tin tức...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              color: Colors.white,
              backgroundColor: Colors.blueAccent,
              strokeWidth: 3,
              // XỬ LÝ PULL TO REFRESH 3 GIÂY
              onRefresh: () async {
                // Tạo hiệu ứng loading thủ công trong 3 giây
                await Future.delayed(const Duration(seconds: 3));
                await newsProvider.fetchNews();
              },
              child: newsProvider.isLoading
                  ? const ShimmerLoading() // Hiện hiệu ứng Shimmer khi load
                  : newsProvider.articles.isEmpty
                  ? const Center(child: Text("Không tìm thấy bài viết nào"))
                  : ListView.builder(
                itemCount: newsProvider.articles.length,
                itemBuilder: (context, index) {
                  final article = newsProvider.articles[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          article.imageUrl,
                          width: 80, height: 80, fit: BoxFit.cover,
                          errorBuilder: (c, o, s) => const Icon(Icons.broken_image),
                        ),
                      ),
                      title: Text(article.title,
                          maxLines: 2,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(article.date, style: const TextStyle(fontSize: 12)),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(articleId: article.id)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}