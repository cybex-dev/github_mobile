import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/const/const.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/liked_users/presentation/cubit/liked_users_cubit.dart';
import 'injection_container.dart';

class GHApp extends StatelessWidget {
  const GHApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: sl<LikedUsersCubit>(),
        ),
      ],
      child: MaterialApp(
        title: appName,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: DashboardPage(),
      ),
    );
  }
}
