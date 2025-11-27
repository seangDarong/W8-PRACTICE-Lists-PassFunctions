import 'package:flutter/material.dart';
import 'database/jokes.dart';
Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: const JokeContainer()
        ),
      ),
    );



class FavoriteCard extends StatelessWidget {
  final bool isFavorite;
  final Joke joke;
  final VoidCallback onFavoriteClick;

  const FavoriteCard({required this.joke,required this.isFavorite, required this.onFavoriteClick, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: onFavoriteClick,
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}

class JokeContainer extends StatefulWidget{

  const JokeContainer({super.key});
  @override 
  State<JokeContainer> createState() => _JokeContainerState();
}

class _JokeContainerState extends State<JokeContainer> {
  int? favoriteIndex;

  void setFavorite(int index){
    setState(() {
      favoriteIndex = index;
    });
  }
  @override  
  Widget build(BuildContext context){
    return ListView.builder(
      itemCount: jokes.length,
      itemBuilder: (context, index){
        return FavoriteCard(joke: jokes[index],
        isFavorite: favoriteIndex == index,
        onFavoriteClick: () => setFavorite(index)
        );
      },
    );
  }
}