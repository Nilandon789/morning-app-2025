import 'package:flutter/material.dart';

class ScorePage extends StatelessWidget {
  const ScorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final table = [
      {'team': 'Man City', 'points': 23},
      {'team': 'Arsenal', 'points': 21},
      {'team': 'Liverpool', 'points': 20},
      {'team': 'Tottenham', 'points': 18},
      {'team': 'Man United', 'points': 16},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: table.map((Map<String, dynamic> team) {
        return Card(
          child: ListTile(
            leading: const Icon(Icons.flag, color: Colors.green),
            title: Text(team['team']),
            trailing: Text('${team['points']} pts'),
          ),
        );
      }).toList(), 
    );
  }
}
