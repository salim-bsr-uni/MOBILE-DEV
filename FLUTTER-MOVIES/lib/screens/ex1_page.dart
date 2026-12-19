import 'package:flutter/material.dart';
import '../data/movies_data.dart';
import '../models/movie.dart';

class Exercice1Page extends StatefulWidget {
  const Exercice1Page({super.key});

  @override
  State<Exercice1Page> createState() => _Exercice1PageState();
}

class _Exercice1PageState extends State<Exercice1Page> {
  late Movie _selectedMovie;

  @override
  void initState() {
    super.initState();
    _selectedMovie = sampleMovies.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 22, 22, 22),
      appBar: AppBar(
        title: const Text('Movies App'),
        backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButton<Movie>(
              value: _selectedMovie,
              isExpanded: true,
              dropdownColor: const Color.fromARGB(255, 46, 46, 46),
              items: sampleMovies.map((movie) {
                return DropdownMenuItem<Movie>(
                  value: movie,
                  child: Text(movie.title),
                );
              }).toList(),
              onChanged: (Movie? newMovie) {
                if (newMovie != null) {
                  setState(() {
                    _selectedMovie = newMovie;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            Card(
              color: const Color.fromARGB(255, 30, 29, 29),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.network(
                    _selectedMovie.posterUrl,
                    height: 360,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 360,
                      color: const Color.fromARGB(255, 53, 52, 52),
                      alignment: Alignment.center,
                      child: const Icon(Icons.movie, size: 64),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedMovie.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _selectedMovie.overview,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Color.fromARGB(179, 223, 223, 223)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ...sampleMovies.map(
              (movie) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedMovie = movie;
                    });
                  },
                  child: Text(
                    movie.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: movie == _selectedMovie
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: movie == _selectedMovie
                          ? Colors.lightBlueAccent
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}