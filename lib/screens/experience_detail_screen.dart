import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          Text(
            experience.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(experience.description),
          const SizedBox(height: 8),
          Text(experience.category),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.star, color: Color.fromARGB(255, 233, 222, 15)),
              const SizedBox(width: 4),
              Text('${experience.starCount} stars'),
            ],
          ),
        ],
      ),
    );
  }
}
