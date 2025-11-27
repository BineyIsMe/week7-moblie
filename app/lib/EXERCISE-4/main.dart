import 'package:flutter/material.dart';
import 'joke.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FavoritePage());
  }
}

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  Jokes? selectedJoke;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: jokesList.map((joke) {
            return FavoriteJokeCard(
              jokes: joke,
              isSelected: selectedJoke == joke,
              onSelect: () {
                setState(() {
                  selectedJoke = joke;
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class FavoriteJokeCard extends StatelessWidget {
  final Jokes jokes;
  final bool isSelected;
  final VoidCallback onSelect;

  const FavoriteJokeCard({
    super.key,
    required this.jokes,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  jokes.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(jokes.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onSelect,
            icon: Icon(
              isSelected ? Icons.favorite : Icons.favorite_border,
              color: isSelected ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class Jokes{
  final String title;
  final String description;
  
  Jokes({required this.title,required this.description});
}
