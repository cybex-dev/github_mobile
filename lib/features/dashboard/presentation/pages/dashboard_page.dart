import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_mobile/features/dashboard/presentation/widgets/search_profile_item.dart';

import '../../../../core/widgets/status_message.dart';
import '../../../../injection_container.dart';
import '../../../gh_router/gh_router.dart';
import '../../../liked_users/presentation/cubit/liked_users_cubit.dart';
import '../../../search/domain/entities/user_search_model/user_search_model.dart';
import '../../../search/presentation/cubit/search_history/search_history_cubit.dart';
import '../../../search/presentation/cubit/search_profiles/search_profiles_cubit.dart';
import '../cubit/dashboard_cubit.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final searchProfilesCubit = SearchProfilesCubit();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => searchProfilesCubit,
        ),
        BlocProvider(
          create: (context) => DashboardCubit(
            searchProfilesCubit: searchProfilesCubit,
            likedUsersCubit: sl<LikedUsersCubit>(),
            searchHistoryCubit: sl<SearchHistoryCubit>(),
          )..fetchData(),
        ),
      ],
      child: _Page(),
    );
  }
}

class _Page extends StatefulWidget {
  const _Page({super.key});

  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  final textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GitHub Search"),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: ListBody(
          children: [
            // Shrinkable search bar
            _SearchField(
              controller: textEditingController,
              onSearch: (e) => _onSearch(context, e),
              onClear: () {
                textEditingController.clear();
                context.read<SearchProfilesCubit>().clear();
                FocusScope.of(context).unfocus();
              },
            ),

            _Content(
              controller: textEditingController,
            ),
          ],
        ),
      ),
    );
  }

  void _onSearch(BuildContext context, String query) {
    final cubit = context.read<SearchProfilesCubit>();
    cubit.search(query);
  }
}

class _SearchField extends StatelessWidget {
  final Function(String) onSearch;
  final Function() onClear;
  final TextEditingController controller;

  const _SearchField({
    required this.onSearch,
    required this.onClear,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Search GitHub Profiles',
          prefixIcon: const Icon(Icons.search),
          suffix: GestureDetector(
            onTap: onClear,
            child: const Icon(Icons.clear),
          ),
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: onSearch,
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final TextEditingController controller;

  const _Content({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        final failure = state.maybeWhen(
          error: (failure) => failure,
          orElse: () => null,
        );
        if (failure != null) {
          return StatusMessage(
            message: failure.message ?? "An error occurred",
            iconData: Icons.error,
          );
        }

        final loading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        final isSearching = state.maybeWhen(
          searching: (_, __, ___, ____, _____, ______) => true,
          orElse: () => false,
        );
        final results = state.maybeWhen(
          loaded: (_, searchResults, __, ___, ____) => searchResults,
          searching: (_, searchResults, __, ___, ____, _____) => searchResults,
          orElse: () => <UserSearchModel>[],
        );
        if ((loading || isSearching) && results.isEmpty) {
          return Column(
            children: [
              const SizedBox(height: 16),
              CircularProgressIndicator(),
            ],
          );
        }

        final query = state.maybeWhen(
          loaded: (query, __, ___, ____, _____) => query,
          searching: (query, __, ___, ____, _____, ______) => query,
          orElse: () => "",
        );
        final likedUsers = state.maybeWhen(
          loaded: (_, __, ___, likedUsers, ____) => likedUsers,
          searching: (_, __, ___, ____, likedUsers, _____) => likedUsers,
          orElse: () => <UserSearchModel>[],
        );
        final previousSearches = state.maybeWhen(
          loaded: (_, __, ___, ____, previousSearches) => previousSearches,
          searching: (_, __, ___, ____, _____, previousSearches) => previousSearches,
          orElse: () => <String>[],
        );

        if (query.isEmpty) {
          if (likedUsers.isEmpty && previousSearches.isEmpty) {
            return StatusMessage(
              iconData: Icons.person_search,
              message: "Start typing to search for profiles...",
            );
          } else {
            final content = <Widget>[
              if (likedUsers.isNotEmpty) _LikedUsers(users: likedUsers),
              if (previousSearches.isNotEmpty)
                _PreviousSearches(
                  previousSearches: previousSearches,
                  controller: controller,
                ),
            ];
            return Column(
              children: content,
            );
          }
        }
        final totalCount = state.maybeWhen(
          loaded: (_, __, totalResults, ___, ____) => totalResults,
          searching: (_, __, totalResults, ___, ____, _____) => totalResults,
          orElse: () => 0,
        );
        final loadingMore = state.maybeWhen(
          searching: (_, __, ___, loadingMore, ____, _____) => loadingMore,
          orElse: () => false,
        );

        return _ResultsView(
          loadingMore: loadingMore,
          list: results,
          totalCount: totalCount,
          likedUsers: likedUsers.map((user) => user.username).toList(),
          onLoadMore: () {
            context.read<SearchProfilesCubit>().loadMore();
          },
        );
      },
    );
  }
}

class _LikedUsers extends StatelessWidget {
  final List<UserSearchModel> users;

  const _LikedUsers({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    if (users.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          child: Text(
            "Favourites",
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.start,
          ),
        ),
        Divider(),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index];
            return SearchProfileItem(
              username: user.username,
              avatarUrl: user.avatarUrl,
              type: user.type,
              isLiked: true,
              // All users in this list are liked
              onTap: () {
                GHRouter.pushAccountDetailsScreen(context, user.username);
              },
            );
          },
        ),
      ],
    );
  }
}

class _PreviousSearches extends StatelessWidget {
  final TextEditingController controller;
  final List<String> previousSearches;

  const _PreviousSearches({super.key, required this.previousSearches, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (previousSearches.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          child: Text(
            "Previous Searches",
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.start,
          ),
        ),
        Divider(),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: previousSearches.length,
          itemBuilder: (context, index) {
            final search = previousSearches[index];
            return ListTile(
              title: Text(search),
              trailing: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  context.read<SearchHistoryCubit>().removeSearch(
                    search,
                    onFailure: (failure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(failure.message ?? "Failed to remove search")),
                      );
                    },
                  );
                },
              ),
              onTap: () {
                controller.value = TextEditingValue(text: search);
                context.read<SearchProfilesCubit>().search(search);
              },
            );
          },
        ),
      ],
    );
  }
}

class _ResultsView extends StatelessWidget {
  final bool loadingMore;
  final List<UserSearchModel> list;
  final List<String> likedUsers;
  final int totalCount;
  final VoidCallback onLoadMore;

  const _ResultsView({
    super.key,
    this.loadingMore = false,
    this.list = const [],
    this.likedUsers = const [],
    this.totalCount = 0,
    required this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    final hasMore = list.length < totalCount;

    return Column(
      children: [
        if (list.isNotEmpty)
          Text(
            "Showing ${list.length ?? 0} of ${totalCount.toString()} profiles",
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ListView.builder(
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
                  onPressed: onLoadMore,
                  child: const Text('Load More'),
                ),
              );
            }
            final profile = list[index];
            return SearchProfileItem(
              username: profile.username,
              avatarUrl: profile.avatarUrl,
              type: profile.type,
              isLiked: likedUsers.contains(profile.username),
              onTap: () {
                GHRouter.pushAccountDetailsScreen(context, profile.username);
                sl<SearchHistoryCubit>().saveSearch(profile.username);
              },
            );
          },
        ),
      ],
    );
  }
}
