import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../liked_users/presentation/cubit/liked_users_cubit.dart';
import '../../domain/entities/repository/repository_model.dart';
import '../../domain/entities/user_account/user_account_model.dart';
import '../bloc/user_account_cubit/user_account_cubit.dart';
import '../bloc/user_account_repos_cubit/user_repos_cubit.dart';
import '../widgets/profile_details_card.dart';
import '../widgets/repo_details_tile.dart';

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
            loaded: (profile) => _PageContent(
              profile: profile,
            ),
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
                _HeartIcon(profile: profile),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () {
                    context.read<UserAccountCubit>().fetchData();
                    context.read<UserReposCubit>().fetchData();
                    context.read<LikedUsersCubit>().fetchData();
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

class _HeartIcon extends StatelessWidget {
  final UserAccountModel profile;

  const _HeartIcon({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LikedUsersCubit, LikedUsersState>(
      builder: (context, state) {
        final liked = state.maybeWhen(
          loaded: (users) => users.any((user) => user.username == profile.username),
          orElse: () => false,
        );
        return state.maybeWhen(
          loaded: (users) {
            return IconButton(
              icon: liked ? const Icon(Icons.favorite, color: Colors.red) : const Icon(Icons.favorite_border),
              onPressed: () {
                final name = profile.username;
                final cubit = context.read<LikedUsersCubit>();
                if (liked) {
                  cubit.unlikeUser(
                    username: profile.username,
                    onSuccess: () {
                      showScaffoldMessage(context, "Unliked $name successfully");
                    },
                  );
                } else {
                  cubit.likeUser(
                    profile: profile,
                    onSuccess: () {
                      showScaffoldMessage(context, "Liked $name successfully");
                    },
                  );
                }
              },
            );
          },
          orElse: () => SizedBox.shrink(),
        );
      },
    );
  }

  void showScaffoldMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _PageContent extends StatefulWidget {
  final UserAccountModel profile;

  const _PageContent({super.key, required this.profile});

  @override
  State<_PageContent> createState() => _PageContentState();
}

class _PageContentState extends State<_PageContent> {
  // final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // controller: _scrollController,
      child: ListBody(
        children: [
          ProfileDetailsCard(profile: widget.profile),
          const SizedBox(height: 16),
          _RepoContent(),
        ],
      ),
    );
  }
}

class _RepoContent extends StatelessWidget {
  const _RepoContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserReposCubit, UserReposState>(
      builder: (context, state) {
        return state.when(
          error: (failure) => Center(child: Text('Error: ${failure.message}')),
          loading: (repos, loadingMore) {
            if(repos.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return _RepoListView(
                list: repos,
                loadingMore: true,
              );
            }
          },
          loaded: (repos, hasMore) => _RepoListView(
            list: repos,
            hasMore: hasMore,
          ),
        );
      },
    );
  }
}

class _RepoListView extends StatelessWidget {
  final List<RepositoryModel> list;
  final bool hasMore;
  final bool loadingMore;

  const _RepoListView({super.key, required this.list, this.hasMore = false, this.loadingMore = false});

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const Center(child: Text('No repositories.'));
    }

    return Column(
      children: [
        Text("Showing ${list.length} repositories", style: Theme.of(context).textTheme.bodyMedium),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length + (hasMore || loadingMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == list.length) {
              if (loadingMore) {
                return const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    context.read<UserReposCubit>().fetchData();
                  },
                  child: const Text('Load More'),
                ),
              );
            }
            final repo = list[index];
            return RepoDetailsTile(repo: repo);
          },
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(
              thickness: 0.5,
              height: 1,
              color: Colors.black,
            );
          },
        ),
      ],
    );
  }
}
