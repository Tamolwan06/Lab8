import 'package:flutter/material.dart';

class CatBreed {
  final int rank;
  final String name;
  final String popularity;
  final String image;

  CatBreed({
    required this.rank,
    required this.name,
    required this.popularity,
    required this.image,
  });
}


class ReorderableDismissibleF1Ranking extends StatefulWidget {
  const ReorderableDismissibleF1Ranking({super.key});

  @override
  State<ReorderableDismissibleF1Ranking> createState() =>
      _ReorderableDismissibleF1RankingState();
}

class _ReorderableDismissibleF1RankingState
    extends State<ReorderableDismissibleF1Ranking> {
  final List<CatBreed> _cats = [
  CatBreed(
    rank: 1,
    name: 'Scottish Fold',
    popularity: 'Very Popular',
    image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8nKknSnmd0yDNjUIuo7zjmj86UYQSt5ewIg&s',
  ),
  CatBreed(
    rank: 2,
    name: 'Thai Cat',
    popularity: 'Popular',
    image: 'https://www.purina.co.th/sites/default/files/2025-07/CAT%2520HERO_0023_Siamese%20%281%29.jpg',
  ),
  CatBreed(
    rank: 3,
    name: 'Mixed Breed',
    popularity: 'Common',
    image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTM7pIkW2sZoFVudjdPsYIr6I-I5v6NmlbNoQ&s',
  ),
  CatBreed(
    rank: 4,
    name: 'Persian',
    popularity: 'Popular',
    image: 'https://headsupfortails.com/cdn/shop/articles/Persian_Cat_1_x630.jpg?v=1754558069',
  ),
];


  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final cat = _cats.removeAt(oldIndex);
      _cats.insert(newIndex, cat);
    });
  }

  void _onDismissed(int index) {
    final cat = _cats[index];
    setState(() => _cats.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red.shade900,
        content: Text(
          'Removed ${cat.name}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xFFFFF6F0),
  appBar: AppBar(
    backgroundColor: Colors.pink.shade200,
    elevation: 0,
    title: const Text(
      '🐾 Cat Breed Popularity',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    centerTitle: true,
  ),
  body: ReorderableListView.builder(
    padding: const EdgeInsets.all(12),
    itemCount: _cats.length,
    onReorder: _onReorder,
    itemBuilder: (context, index) {
      final cat = _cats[index];

      return Dismissible(
        key: ValueKey(cat.name),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: Colors.pink.shade300,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        onDismissed: (_) => _onDismissed(index),
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            leading: ReorderableDragStartListener(
              index: index,
              child: CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(cat.image),
              ),
            ),
            title: Text(
              cat.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              cat.popularity,
              style: TextStyle(
                color: Colors.brown.shade400,
              ),
            ),
            trailing: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.pink.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '#${cat.rank}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      );
    },
  ),
);

  }
}
