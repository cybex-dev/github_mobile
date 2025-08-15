import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../const/svgs.dart';

class CachedAvatarImage extends StatelessWidget {
  final String avatarUrl;

  const CachedAvatarImage({super.key, required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: avatarUrl,
      imageBuilder: (context, imageProvider) => CircleAvatar(backgroundImage: imageProvider),
      placeholder: (context, url) => const CircularProgressIndicator(),
      errorWidget: (context, url, error) => SvgPicture.asset(SvgImages.githubUser),
    );
  }
}
