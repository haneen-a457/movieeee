import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/movieprovider.dart';
import 'package:flutter_application_1/widgets/movieitem.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var providerObject = Provider.of<Movieprovider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Movies",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
      ),

      body: Consumer<Movieprovider>(
        builder: (context, movieProvider, child) {
          final movie = movieProvider.moviesObject?.result;

          if (movie == null) {
            providerObject.RequestMovies();
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: movie.length,

              itemBuilder: (context, index) {
                return MovieItem(movie: movie[index]);
              },
            );
          }
        },
      ),
    );
  }
}
