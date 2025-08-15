import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:github_mobile/core/enums/profile_type.dart';
import 'package:github_mobile/core/widgets/cached_avatar_image.dart';

import '../../../../core/const/svgs.dart';

class ProfileListItem extends StatelessWidget {
  final String username;
  final String avatarUrl;
  final ProfileType type;
  final VoidCallback onTap;

  const ProfileListItem({
    super.key,
    required this.username,
    required this.avatarUrl,
    required this.type,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CachedAvatarImage(avatarUrl: avatarUrl),
      title: Text(username),
      subtitle: Text(type.name),
      onTap: onTap,
    );
  }
}
