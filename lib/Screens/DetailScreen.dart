import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DetailScreen extends StatefulWidget {
  final int id;

  const DetailScreen({super.key, required this.id});

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Map<String, dynamic>? movieDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMovieDetails();
  }

  Future<void> fetchMovieDetails() async {
    final url = Uri.parse(
        'https://api.themoviedb.org/3/movie/${widget.id}?api_key=a254c43033a88706423ba23ac2beb145&language=en-US');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          movieDetails = data;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print('Error fetching movie details: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: ()
            {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Text(movieDetails != null ? movieDetails!['title'] : 'Loading...',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.orange,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: Colors.orange))
          : movieDetails == null
          ? Center(child: Text('Failed to load movie details'))
          : SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            movieDetails!['poster_path'] != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://image.tmdb.org/t/p/w500${movieDetails!['poster_path']}',
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
                : Container(height: 200, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              movieDetails!['title'] ?? 'No Title',
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.orangeAccent, size: 18),
                SizedBox(width: 6),
                Text(
                  movieDetails!['release_date'] ?? 'Unknown',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              movieDetails!['overview'] ?? 'No description available.',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            // Add more movie details here if needed
          ],
        ),
      ),
      backgroundColor: Color(0xFF1C1C1E),
    );
  }
}
