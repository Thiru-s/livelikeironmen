import 'package:flutter/material.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:velocity_x/velocity_x.dart';


class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final Function()? onTap;
  final double titleFontSize;
  final Widget? leadingImage;
  final Widget? calenderWidget;
  final Widget? addWidget;
  final Widget? notificationWidget;
  final bool titleCenter;
  final FontWeight? fontWeight;
  const CustomAppBar({super.key,
    required this.title,
    this.onTap,
    this.titleFontSize = 19,
    this.fontWeight = FontWeight.w700,
    this.leadingImage, // Default font size
    this.calenderWidget,
    this.addWidget,
    this.notificationWidget,
    this.titleCenter = true,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
 }

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(80.0),
      child: AppBar(
        backgroundColor: AppColors.bgColor,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0.0,
       // leadingWidth: 55,
        centerTitle: widget.titleCenter,
        title: mediumText14(context, widget.title,
            fontSize: widget.titleFontSize,
            fontWeight: widget.fontWeight, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center).pOnly(right: widget.title=="Daily Devotional"?18:0),
        leading: IconButton(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          icon: const Icon(Icons.menu,size: 30,),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),

       /* leading: GestureDetector(
          onTap: widget.onTap ?? (){
            Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: widget.leadingImage ?? Image.asset("assets/images/back.png", height: 34, width: 34), // Use your desired back icon
          ),
        ),*/
        actions: [
          if(widget.calenderWidget!=null)widget.calenderWidget!,
          if(widget.addWidget!=null)widget.addWidget!,
          if(widget.notificationWidget!=null)widget.notificationWidget!,
        ],
      ),
    );
  }
}



/*class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Function()? onTap;
  final double titleFontSize;
  final Widget? leadingImage;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onTap,
    this.titleFontSize = 19,
    this.leadingImage,// Default font size
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(80.0),
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.bgColor,
        elevation: 0.0,
        leadingWidth: 55,
        centerTitle: true,
        title:mediumText14(context,title,
            fontSize: titleFontSize,
            fontWeight: FontWeight.w700,maxLines: 2,overflow: TextOverflow.ellipsis,textAlign: TextAlign.center),
        leading: GestureDetector(
          onTap: onTap ?? () {
            Navigator.of(context).pop();
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 13.0),
            child: leadingImage ?? Image.asset("assets/images/back.png", height: 34,width: 34,), // Use your desired back icon
          //  child: leadingImage ?? customImageAsset(imagePath: "assets/images/back.png",height: 34,width: 34), // Use your desired back icon
          ),
        ),
          actions: [
              MyInkWell(
                onTap: ()async{

                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: Image.asset(
                    "assets/images/calender.png",
                    height: 22,
                    width: 22,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 18),
                child: Image.asset(
                  "assets/images/add.png",
                  height: 30,
                  width: 30,
                ),
              ),
            ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}*/
