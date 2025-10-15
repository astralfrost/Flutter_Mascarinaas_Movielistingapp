import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Listing App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MovieList(),
    );
  }
}
class MovieList extends StatelessWidget {
  const MovieList({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> movies = [
      {'title': 'Inception', 'genre': 'Sci-Fi'},
      {'title': 'Frozen II', 'genre': 'Animation'},
      {'title': 'The Dark Knight', 'genre': 'Action'},
      {'title': 'Titanic', 'genre': 'Romance'},
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie List'),
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.movie),
            title: Text(movies[index]['title']!),
            subtitle: Text(movies[index]['genre']!),
            trailing: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("You're watching ${movies[index]['title']} – ${movies[index]['genre']}"),
                  ),
                );
                print("Playing ${movies[index]['title']} now!");
              },
              child: const Text('Play'),
            ),
          );
        },
      ),
    );
  }
}