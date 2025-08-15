import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:github_mobile/core/const/svgs.dart';
import 'package:github_mobile/features/search/presentation/bloc/search_profiles_cubit/search_profiles_cubit.dart';

import '../../../../injection_container.dart';
import '../../domain/entities/github_profile.dart';
import '../widgets/error_text.dart';
import '../widgets/profile_list_item.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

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
    return BlocBuilder<SearchProfilesCubit, SearchProfilesState>(
      builder: (context, state) {
        return Column(
          children: [
            _SearchField(
              onSearch: (e) => _onSearch(context, e),
            ),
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
                    return Center(child: ErrorText(failure: failure));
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

class _SearchField extends StatelessWidget {
  final Function(String) onSearch;

  const _SearchField({
    super.key,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        onSubmitted: onSearch,
        decoration: InputDecoration(labelText: 'Search GitHub Profiles', border: OutlineInputBorder()),
      ),
    );
  }
}

class _ResultsView extends StatelessWidget {
  final bool searching;
  final bool loadingMore;
  final List<GitHubProfile>? profiles;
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

    if (list.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (searching) Text('Searching...') else Text('Start typing to search.'),
        ],
      );
    }

    return Column(
      children: [
        if (searching && !loadingMore) const CircularProgressIndicator(),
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
                if(loadingMore) {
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
                  // TODO
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
