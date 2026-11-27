import 'package:flutter/material.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;
import 'package:superhero/features/home/application/search_heroes_use_case.dart';

class HomeViewModel extends ChangeNotifier {
  final SearchHeroesUseCase _searchHeroes;

  new({required this._searchHeroes});

  List<hero.Hero> heroes = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> searchHeroes(String query) async {
    isLoading = true;
    notifyListeners();

    try {
      heroes = await _searchHeroes.execute(query);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners(); 
    }
  }
}
