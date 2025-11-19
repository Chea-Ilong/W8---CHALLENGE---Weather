import 'package:flutter/material.dart';

List<String> images = [
  "assets/season/spring.png",
  "assets/season/summer.png",
  "assets/season/fall.png",
  "assets/season/winter.png",
];

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('SEASONS'),
          centerTitle: true,
          backgroundColor: Colors.purple,
        ),
        body: const Padding(
          padding: EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SeasonCard(country: 'FRANCE'),
              SeasonCard(country: 'CAMBODIA'),
            ],
          ),
        ),
      ),
    ),
  );
}

class SeasonCard extends StatefulWidget {
  final String country;

  const SeasonCard({
    super.key,
    required this.country,
  });

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  int currentIndex = 0;

  void goToNext() {
    setState(() {
      currentIndex = currentIndex == images.length - 1 ? 0 : currentIndex + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: goToNext,
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Image.asset(
                images[currentIndex],
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                widget.country,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
