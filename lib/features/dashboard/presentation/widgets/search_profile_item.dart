import 'package:flutter/material.dart';
import 'package:github_mobile/core/enums/profile_type.dart';
import 'package:github_mobile/core/widgets/cached_avatar_image.dart';

class SearchProfileItem extends StatelessWidget {
  final String username;
  final String avatarUrl;
  final ProfileType type;
  final bool isLiked;
  final VoidCallback onTap;

  const SearchProfileItem({
    super.key,
    required this.username,
    required this.avatarUrl,
    required this.type,
    required this.isLiked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CachedAvatarImage(avatarUrl: avatarUrl),
      title: Text(username),
      subtitle: Text(type.name),
      trailing: isLiked ? Icon(Icons.favorite, color: Colors.red,) : null,
      onTap: onTap,
    );
  }
}
