import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool showBack;
  final Color textcolor;
  final Color? imageBgColor;
  final Color imagecolor;
  final PreferredSizeWidget? bottom;
  const CustomAppBar({
    super.key,
    required this.imagecolor,

    required this.textcolor,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    this.imageBgColor,

    this.bottom,

    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // 🔹 Responsive font sizes
    final double titleFontSize = screenWidth < 600
        ? 16
        : screenWidth < 1024
        ? 18
        : 20;

    final double subtitleFontSize = screenWidth < 600
        ? 12
        : screenWidth < 1024
        ? 13
        : 14;

    // 🔹 Responsive image size
    final double imageSize = screenWidth < 600
        ? 28
        : screenWidth < 1024
        ? 32
        : 36;
    return AppBar(
      //  centerTitle: true,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            )
          : null,
      backgroundColor: Colors.white,
      elevation: 1,
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Card(
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: imageBgColor ?? Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    imagePath,

                    //  height: 35,
                    height: imageSize,
                    width: imageSize,

                    // width: 35,
                    color: Colors.white,
                  ),
                ),
              ),
              // Image.asset(imagePath, height: 35, width: 35, color: imagecolor),
              SizedBox(width: 6),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 1,
                      title,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        color: textcolor,
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      maxLines: screenWidth < 600 ? 1 : 2,

                      subtitle,
                      style: TextStyle(
                        overflow: TextOverflow.ellipsis,
                        color: Colors.black,
                        fontSize: subtitleFontSize,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize {
    return Size.fromHeight(72 + (bottom?.preferredSize.height ?? 0));
  }
}
