// lib/providers/news_provider.dart
import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Article> _articles = [];
  List<Article> _filteredArticles = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Article> get articles => _filteredArticles;
  List<Article> get favoriteArticles => _articles.where((a) => a.isFavorite).toList();
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  NewsProvider() {
    fetchNews();
  }

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _articles = await _apiService.fetchArticles();
      _filteredArticles = _articles;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    if (query.isEmpty) {
      _filteredArticles = _articles;
    } else {
      _filteredArticles = _articles
          .where((article) => article.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(int id) {
    final index = _articles.indexWhere((article) => article.id == id);
    if (index != -1) {
      _articles[index].isFavorite = !_articles[index].isFavorite;
      notifyListeners();
    }
  }
}