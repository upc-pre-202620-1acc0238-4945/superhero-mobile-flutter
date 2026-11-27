import 'package:flutter/material.dart';
import 'package:superhero/features/home/domain/hero.dart' as hero;

class HeroCard extends StatelessWidget {
  const new({super.key, required this.item});
  final hero.Hero item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Image.network(
                item.image,
                width: 96,
                height: 96,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
              ),
              Text(item.name )
            ],
          ),
        ),
      ),
    );
  }
}
