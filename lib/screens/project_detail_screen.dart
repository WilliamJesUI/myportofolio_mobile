import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final thumbnail = project.thumbnail;
    final downloadUrl = project.downloadUrl;

    return Scaffold(
      appBar: AppBar(title: Text(project.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (thumbnail != null && thumbnail.isNotEmpty)
            Image.network(
              thumbnail,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          const SizedBox(height: 16),
          Text(project.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(project.description),
          if (downloadUrl != null && downloadUrl.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Download: $downloadUrl'),
          ],
        ],
      ),
    );
  }
}
