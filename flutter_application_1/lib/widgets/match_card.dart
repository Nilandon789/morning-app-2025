import 'package:flutter/material.dart';
import 'dart:math';

class MatchResultsPage extends StatelessWidget {
  const MatchResultsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<String> teams = [
      'Man City', 'Arsenal', 'Liverpool', 'Chelsea', 'Man United', 'Tottenham'
    ];

    final random = Random();
    final matches = List.generate(5, (index) {
      final team1 = teams[random.nextInt(teams.length)];
      String team2;
      do {
        team2 = teams[random.nextInt(teams.length)];
      } while (team1 == team2);
      return {
        'team1': team1,
        'team2': team2,
        'score1': random.nextInt(5),
        'score2': random.nextInt(5),
      };
    });

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.sports_soccer, color: Colors.green),
            title: Text('${match['team1']} vs ${match['team2']}'),
            subtitle: Text('Score: ${match['score1']} - ${match['score2']}'),
          ),
        );
      },
    );
  }
}
