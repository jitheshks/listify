import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:listify/features/profile/provider/profile_provider.dart';
class AppAppBar extends ConsumerWidget
    implements PreferredSizeWidget {

  final String title;
  final TextStyle? titleStyle;
  final Widget? leading;
  final Widget? trailing;
  final bool showProfile;

  const AppAppBar({
    super.key,
    required this.title,
    this.titleStyle,
    this.leading,
    this.trailing,
    this.showProfile = true,
  });

  @override
  Widget build(
  BuildContext context,
  WidgetRef ref,
){

  final profileState =
    ref.watch(profileProvider);

final image =
    profileState.selectedImage;
    return AppBar(
      leading: leading,

      title: Text(
        title,
        style: titleStyle,
      ),

      actions: [
        if (trailing != null)
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: trailing!,
          )
        else if (showProfile)
          Padding(
  padding:  EdgeInsets.only(
    right: 16,
  ),
  child: CircleAvatar(
    radius: 18,
    backgroundImage:
        image != null
            ? FileImage(image)
            : null,
    child: image == null
        ? const Icon(Icons.person)
        : null,
  ),
),
      ],
    );
  }

  @override
  Size get preferredSize => AppBar().preferredSize;
}