import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:popcorn_view/Screens/DetailScreen.dart';

class Catorizemovie extends StatefulWidget {
  final int categoryId;
  final String name;
  const Catorizemovie({super.key, required this.categoryId, required this.name});


  @override
  State<Catorizemovie> createState() => _CatorizemovieState();
}

class _CatorizemovieState extends State<Catorizemovie> {
  List<dynamic> items = [];
  bool isLoading = true;
  int page = 1;



  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final url = Uri.parse(
        'https://api.themoviedb.org/3/discover/movie?api_key=a254c43033a88706423ba23ac2beb145&with_genres=${widget.categoryId}&page=$page'
    );
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        final List<dynamic> dataIs = jsonData['results'];
        setState(() {
          items = dataIs;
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title:widget.name,
      home: Scaffold(
        backgroundColor: const Color(0xFF1C1C1E),
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          centerTitle: true,

            title: Text('${widget.name}',  // ✅ Correct
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            SizedBox(height: 20),
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator(color: Colors.orange))
                  : ListView.builder(
                itemCount: items.length + 1,
                itemBuilder: (context, index) {
                  if (index < items.length) {
                    final movie = items[index];

                    return Card(
                      color: Color(0xFF2C2C2E),
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                            child: movie['poster_path'] != null
                                ? Image.network(
                              'https://image.tmdb.org/t/p/w500${movie['poster_path']}',
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            )
                                : Container(
                              height: 220,
                              color: Colors.grey[700],
                              child: Center(
                                  child: Icon(Icons.image_not_supported,
                                      color: Colors.white)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  movie['title'] ?? 'No Title',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.amber, size: 18),
                                    SizedBox(width: 4),
                                    Text(
                                      movie['vote_average'] != null
                                          ? movie['vote_average']
                                          .toStringAsFixed(1)
                                          : 'N/A',
                                      style: TextStyle(
                                          color: Colors.white70, fontSize: 14),
                                    ),
                                    SizedBox(width: 16),
                                    Icon(Icons.calendar_today,
                                        color: Colors.orangeAccent, size: 16),
                                    SizedBox(width: 4),
                                    Text(
                                      movie['release_date'] ?? 'Unknown',
                                      style: TextStyle(
                                          color: Colors.white70, fontSize: 14),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.orangeAccent,
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              DetailScreen(id: movie['id']),
                                        ),
                                      );
                                    },
                                    child: Text("More..."),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              page = page + 1;
                              isLoading = true;
                              fetchData();
                            });
                          },
                          child: Text(
                            'Next',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
