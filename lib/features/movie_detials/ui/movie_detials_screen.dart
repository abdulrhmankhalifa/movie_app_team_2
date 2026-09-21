import 'package:flutter/material.dart';
import 'package:movies_app/features/movie_detials/ui/widgets/movie_poster.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final heightQuery = MediaQuery.of(context).size.height;
    final widthQuery = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(child: Column(children: [MoviePoster()])),
    );
  }
}
