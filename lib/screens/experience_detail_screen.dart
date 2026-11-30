import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  Future<void> _delete(BuildContext context) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final auth = context.read<AuthState>();
    final api = context.read<ApiClient>();
    final token = auth.token;
    final id = experience.id;
    if (token == null || id == null) return;

    // 1. Ask for confirmation first.
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete experience?'),
        content: Text('"${experience.title}" will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    // 2. Send the DELETE request and handle each outcome.
    try {
      await api.deleteExperience(id, token: token);
      messenger.showSnackBar(
        const SnackBar(content: Text('Experience deleted.')),
      );
      navigator.pop(true); // tells the list screen to reload
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await auth.logout();
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Session expired. Please log in again.'),
          ),
        );
      } else if (e.statusCode == 403) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Only the portfolio owner can delete this.'),
          ),
        );
      } else if (e.statusCode == 404) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Already deleted.')),
        );
        navigator.pop(true);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text('Delete failed (${e.statusCode}).')),
        );
      }
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not reach the server.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthState>().isLoggedIn;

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
          if (experience.starredByNames.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Starred by: ${experience.starredByNames}'),
          ],
          if (isLoggedIn) ...[
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _delete(context),
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
            ),
          ],
        ],
      ),
    );
  }
}
