// lib/views/favorites_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favArticles = Provider.of<NewsProvider>(context).favoriteArticles;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài viết yêu thích'),
      ),
      body: favArticles.isEmpty
          ? const Center(child: Text('Chưa có bài viết yêu thích nào!'))
          : ListView.builder(
        itemCount: favArticles.length,
        itemBuilder: (context, index) {
          final article = favArticles[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              leading: Image.network(article.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
              title: Text(article.title, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () => Provider.of<NewsProvider>(context, listen: false).toggleFavorite(article.id),
              ),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(articleId: article.id)),
              ),
            ),
          );
        },
      ),
    );
  }
}