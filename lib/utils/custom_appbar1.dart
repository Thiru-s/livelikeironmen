import 'package:flutter/material.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';

class CustomAppBar1 extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final Function()? onTap;
  final double titleFontSize;
  final Widget? leadingImage;
  final Widget? calenderWidget;
  final Widget? addWidget;
  const CustomAppBar1({super.key,
    required this.title,
    this.onTap,
    this.titleFontSize = 20,
    this.leadingImage, // Default font size
    this.calenderWidget,
    this.addWidget
  });

  @override
  State<CustomAppBar1> createState() => _CustomAppBar1State();
  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}

class _CustomAppBar1State extends State<CustomAppBar1> {
  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(80.0),
      child: AppBar(
        backgroundColor: AppColors.bgColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0.0,
        leadingWidth: 55,
        centerTitle: true,
        title: largeText16(context, widget.title,
            fontSize: widget.titleFontSize,
            fontWeight: FontWeight.w700, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
         leading: GestureDetector(
          onTap: widget.onTap ?? (){
            Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: widget.leadingImage ?? Image.asset("assets/images/back.png", height: 34, width: 34), // Use your desired back icon
          ),
        ),
        actions: [
          if(widget.calenderWidget!=null)widget.calenderWidget!,
          if(widget.addWidget!=null)widget.addWidget!,

        ],
      ),
    );
  }
}