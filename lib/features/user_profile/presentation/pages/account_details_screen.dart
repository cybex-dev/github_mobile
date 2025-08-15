import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_mobile/core/utils/datetime_utils/datetime_utils.dart';
import 'package:github_mobile/core/widgets/cached_avatar_image.dart';
import 'package:github_mobile/features/user_profile/presentation/bloc/user_account_cubit/user_account_cubit.dart';

import '../../domain/entities/gh_profile/gh_profile.dart';

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // view GHProfile, name, bio, star count, user profile, etc.
    return Scaffold(
      appBar: _AppBar(),
      body: BlocBuilder<UserAccountCubit, UserAccountState>(
        builder: (context, state) {
          return state.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (failure) => Center(child: Text('Error: ${failure.message}')),
            loaded: (profile) => _ProfileDetailsCard(profile: profile),
          );
        },
      ),
    );
  }
}

class _AppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserAccountCubit, UserAccountState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (profile) {
            return AppBar(
              title: Text(
                profile.username,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () {
                    context.read<UserAccountCubit>().fetchData();
                  },
                ),
              ],
            );
          },
          error: (failure) => AppBar(),
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _ProfileDetailsCard extends StatelessWidget {
  final GHProfile profile;

  const _ProfileDetailsCard({super.key, required this.profile});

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
