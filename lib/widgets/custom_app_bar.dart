import 'package:flutter/material.dart';
import 'package:huert_app/styles/app_text_styles.dart';
import 'package:huert_app/styles/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? titleImage;
  final bool showBack;

  const CustomAppBar({
    super.key,
    this.title = '', 
    this.titleImage,
    this.showBack = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: greenapp,
      elevation: 2,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
              icon: Image.asset('assets/images/volver.png'),
              tooltip: 'Volver',
              onPressed: () => Navigator.pop(context),
            )
          : null,
      title: titleImage != null
          ? Image.asset(
              titleImage!,
              height: 60,
              errorBuilder: (_, __, ___) =>
                  Text(title, style: AppTextStyles.appBarTitle),
            )    
      : Text(title, style: AppTextStyles.appBarTitle),
    );
  }
}