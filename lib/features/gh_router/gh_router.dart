import 'package:flutter/material.dart';

import 'gh_router_factory.dart';

class GHRouter {
  static Future<void> _pushPage({
    required BuildContext context,
    required Widget page,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => page),
    );
  }

  static Future<void> pushAccountDetailsScreen(BuildContext context, String username) async {
    await _pushPage(
      context: context,
      page: GHRouterFactory.getAccountDetailsPage(username),
    );
  }
}
