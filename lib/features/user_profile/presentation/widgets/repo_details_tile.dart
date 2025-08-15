import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:github_mobile/core/utils/datetime_utils/datetime_utils.dart';
import 'package:github_mobile/features/user_profile/domain/entities/gh_repo/gh_repo.dart';

class RepoDetailsTile extends StatelessWidget {
  final GHRepo repo;

  const RepoDetailsTile({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        repo.name,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (repo.description ?? "").isNotEmpty ? repo.description! : 'No description available',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            'Created: ${DateTimeUtils.formatDateTime(repo.createdAt)}',
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          if ((repo.language ?? "").isNotEmpty) Chip(label: Text(repo.language!), shape: StadiumBorder(), padding: const EdgeInsets.symmetric(horizontal: 2),),
        ],
      ),
      isThreeLine: true,
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('Stars: ${repo.stargazersCount}'),
          Text('Forks: ${repo.forksCount}'),
          Text('Watchers: ${repo.watchers}'),
        ],
      ),
      onTap: () {
        Clipboard.setData(ClipboardData(text: repo.htmlUrl));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Repository URL copied to clipboard.')),
        );
      },
    );
  }
}
