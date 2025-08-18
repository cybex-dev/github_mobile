import 'package:flutter/material.dart';

import '../../../../core/utils/datetime_utils/datetime_utils.dart';
import '../../../../core/widgets/cached_avatar_image.dart';
import '../../domain/entities/user_account/user_account_model.dart';

class ProfileDetailsCard extends StatelessWidget {
  final UserAccountModel profile;

  const ProfileDetailsCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CachedAvatarImage(
                avatarUrl: profile.avatarUrl ?? "",
              ),
              title: Text(
                profile.name ?? "No name",
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                'Created: ${DateTimeUtils.formatDateOnly(profile.createdAt)}',
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Public Repos: ${profile.publicRepos}'),
                  Text('Public Gists: ${profile.publicGists}'),
                  Text('Followers: ${profile.followers}'),
                  Text('Following: ${profile.following}'),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              width: double.infinity,
              child: Text(
                (profile.bio?.isNotEmpty ?? false) ? profile.bio! : 'No bio available',
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
  }
}