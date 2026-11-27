import 'package:flutter/material.dart';
import 'package:superhero/features/home/presentation/hero_card.dart';
import 'package:superhero/features/home/presentation/home_view_model.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HomePage extends StatelessWidget {
  final HomeViewModel _viewModel;
  const new({super.key, required this._viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        List<hero.Hero> items = _viewModel.heroes;
        bool isLoading = _viewModel.isLoading;
        String? errorMessage = _viewModel.errorMessage;

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: TextField(
                    decoration: InputDecoration(border: OutlineInputBorder()),
                    onSubmitted: (value) {
                      _viewModel.searchHeroes(value);
                    },
                  ),
                ),
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : errorMessage != null
                      ? Center(child: Text(errorMessage))
                      : ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (context, index) {
                            final hero.Hero item = items[index];
                            return HeroCard(item: item);
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
