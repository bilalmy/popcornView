import 'package:flutter/material.dart';
import 'package:popcorn_view/Screens/CatorizeMovie.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  Widget categoryButton(BuildContext context, String name, IconData icon) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple[700],
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: () {
        if (name == 'ACTION') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 28,name: name,)),
          );
        }
        if (name == 'ADVENTURE') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 12,name: name,)),
          );
        }
        if (name == 'COMEDY') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 35,name: name,)),
          );
        }
        if (name == 'CRIME') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 80,name: name,)),
          );
        }
        if (name == 'HORROR') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 27,name: name,)),
          );
        }
        if (name == 'HISTORY') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Catorizemovie(categoryId: 36,name: name,)),
          );
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: const Text(
          '🎬 Categories',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(children: [Expanded(child: categoryButton(context, 'ACTION', Icons.flash_on))]),
            const SizedBox(height: 16),
            Row(children: [Expanded(child: categoryButton(context, 'ADVENTURE', Icons.explore))]),
            const SizedBox(height: 16),
            Row(children: [Expanded(child: categoryButton(context, 'COMEDY', Icons.sentiment_very_satisfied))]),
            const SizedBox(height: 16),
            Row(children: [Expanded(child: categoryButton(context, 'CRIME', Icons.gavel))]),
            const SizedBox(height: 16),
            Row(children: [Expanded(child: categoryButton(context, 'HORROR', Icons.warning))]),
            const SizedBox(height: 16),
            Row(children: [Expanded(child: categoryButton(context, 'HISTORY', Icons.book))]),
          ],
        ),
      ),
    );
  }
}
