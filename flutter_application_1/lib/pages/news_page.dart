import 'package:flutter/material.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final newsList = [
      'Man City has won 5 matches in a row.!',
      'Arsenal secured a last-minute win',
      'Manchester United prepare to sack coach after 3 consecutive losses',
      'Liverpool beat Spurs 4-1 at home.',
      'Chelsea signs new Brazilian player'
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: newsList.length,
      itemBuilder: (context, index) => Card(
        child: ListTile(
          leading: const Icon(Icons.article, color: Colors.green),
          title: Text(newsList[index]),
        ),
      ),
    );
  }
}
