import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../user_profile/presentation/bloc/user_account_cubit/user_account_cubit.dart';
import '../user_profile/presentation/bloc/user_account_repos_cubit/user_repos_cubit.dart';
import '../user_profile/presentation/pages/account_details_screen.dart';

class GHRouterFactory {
  static Widget getAccountDetailsPage(String username) {
    return MultiBlocProvider(
      key: UniqueKey(),
      providers: [
        BlocProvider(
          create: (context) => UserAccountCubit(username)..fetchData(), // Fetch user data immediately
        ),
        BlocProvider(
          create: (context) => UserReposCubit(username)..fetchData(), // Fetch repo data immediately
        ),
      ],
      child: AccountDetailsScreen(),
    );
  }
}
