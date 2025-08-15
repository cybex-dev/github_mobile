import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_mobile/features/liked_users/presentation/cubit/liked_users_cubit.dart';
import 'package:github_mobile/features/search/presentation/bloc/search_profiles_cubit/search_profiles_cubit.dart';

import '../../../../injection_container.dart';
import '../../../gh_router/gh_router.dart';
import '../../domain/entities/user_search_model/user_search_model.dart';
import '../widgets/error_text.dart';
import '../widgets/profile_list_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Mobile')),
      body: BlocProvider.value(
        value: sl<SearchProfilesCubit>(),
        child: _Page(),
      ),
    );
  }
}

class _Page extends StatelessWidget {
  const _Page({super.key});

  @override
  Widget build(BuildContext context) {
    final textEditingController = TextEditingController();
    return BlocBuilder<SearchProfilesCubit, SearchProfilesState>(
      builder: (context, state) {
        return Column(
          children: [
            _SearchField(
              controller: textEditingController,
              onSearch: (e) => _onSearch(context, e),
              onClear: () {
                textEditingController.clear();
                context.read<SearchProfilesCubit>().clear();
              },
            ),
            _LikedUsers(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: state.when(
                  searching: (_, profiles, totalCount, loadingMore) {
                    final list = profiles ?? [];
                    if (list.isEmpty) {
                      return const Center(child: Text('Start typing to search for profiles...'));
                    } else {
                      return _ResultsView(
                        searching: true,
                        loadingMore: loadingMore,
                        profiles: profiles,
                        totalCount: totalCount!,
                        onLoadMore: () {
                          context.read<SearchProfilesCubit>().loadMore();
                        },
                      );
                    }
                  },
                  withResults: (_, profiles, totalCount) {
                    return _ResultsView(
                      profiles: profiles,
                      totalCount: totalCount,
                      onLoadMore: () {
                        context.read<SearchProfilesCubit>().loadMore();
                      },
                    );
                  },
                  withError: (failure) {
                    return Column(
                      children: [
                        Icon(Icons.error, color: Colors.red, size: 48),
                        const SizedBox(height: 16),
                        ErrorText(failure: failure),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _onSearch(BuildContext context, String query) {
    final cubit = context.read<SearchProfilesCubit>();
    cubit.search(query);
  }
}

class _LikedUsers extends StatelessWidget {
  const _LikedUsers({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LikedUsersCubit, LikedUsersState>(
      builder: (context, state) {
        final users = state.maybeWhen(loaded: (users) => users, orElse: () => []);
        if (users.isEmpty) {
          return SizedBox.shrink();
        }

        return ListView.builder(
          shrinkWrap: true,
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return ProfileListItem(
              username: user.username,
              avatarUrl: user.avatarUrl,
              type: user.type,
              onTap: () {
                GHRouter.pushAccountDetailsScreen(context, user.username);
              },
            );
          },
        );
      },
    );
  }
}

class _SearchField extends StatelessWidget {
  final Function(String) onSearch;
  final Function() onClear;
  final TextEditingController controller;

  const _SearchField({
    super.key,
    required this.onSearch,
    required this.onClear,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: controller,
        onSubmitted: onSearch,
        decoration: InputDecoration(
          labelText: 'Search GitHub Profiles',
          border: OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            onPressed: onClear,
          ),
        ),
      ),
    );
  }
}

class _ResultsView extends StatelessWidget {
  final bool searching;
  final bool loadingMore;
  final List<UserSearchModel>? profiles;
  final int totalCount;
  final VoidCallback onLoadMore;

  const _ResultsView({
    super.key,
    this.searching = false,
    this.loadingMore = false,
    this.profiles = const [],
    this.totalCount = 0,
    required this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final list = profiles ?? [];
    final hasMore = list.length < totalCount;

    return Column(
      children: [
        if (searching && !loadingMore) const CircularProgressIndicator(),
        if (list.isNotEmpty)
          Text(
            "Showing ${profiles?.length ?? 0} of ${totalCount.toString()} profiles",
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        Expanded(
          child: ListView.builder(
            shrinkWrap: true,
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
                    onPressed: onLoadMore,
                    child: const Text('Load More'),
                  ),
                );
              }
              final profile = list[index];
              return ProfileListItem(
                username: profile.username,
                avatarUrl: profile.avatarUrl,
                type: profile.type,
                onTap: () {
                  GHRouter.pushAccountDetailsScreen(context, profile.username);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
