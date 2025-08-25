import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
class ExpandableText extends StatefulWidget {
  final String text;
  final double fontSize;

  const ExpandableText({super.key, required this.text, this.fontSize = 14});

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  String firstHalf = "";
  String secondHalf = "";

  bool flag = true;

  late Widget first, later;

  @override
  void initState() {
    initialize();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    initialize();
    super.didChangeDependencies();
  }



  @override
  Widget build(BuildContext context) {
    initialize();
    return Container(
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.symmetric( vertical: 6.0),
      child: secondHalf.isEmpty
          ? HtmlWidget(
        firstHalf,
          textStyle:const TextStyle(color: Colors.white)
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          HtmlWidget(flag ? ("$firstHalf...") : (firstHalf + secondHalf),
              textStyle:const TextStyle(color: Colors.white)
          ),
          UiHelper.verticalSpace(height: 10),
          InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Text(
                  flag ? 'Read More' : 'Read Less', ///"weiterlesen..." : "show less"
                  style:  const TextStyle(
                      fontSize: 14,
                      fontFamily: AppConstants.fontFamily,
                      fontWeight: FontWeight.w500,
                      color: Colors.orange),
                ),
              ],
            ),
            onTap: () {
              setState(() {
                flag = !flag;
              });
            },
          ),
        ],
      ),
    );
  }

  void initialize() {
    int count = 0;
    bool isTag = false;

    for(int i = 0; i < widget.text.length; i++) {
      if (widget.text[i] == '<') {
        isTag = true;
      }
      else if (widget.text[i] == '>') {
        isTag = false;
      }
      if (isTag) {
        count++;
        //tags += widget.text[i];
      }
    }

    if (widget.text.length > 150) {
      /*firstHalf = widget.text.substring(0, 100 + count~/2);
      secondHalf = widget.text.substring(100+count~/2, widget.text.length);*/
      firstHalf = widget.text.substring(0, 150);
      secondHalf = widget.text.substring(150, widget.text.length);
    } else {
      firstHalf = widget.text;
      secondHalf = "";
    }

    first = HtmlWidget(firstHalf);


    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   if(widget.text!=null && widget.text.isNotEmpty){
    //     setState(() {
    //       // print("text inside expandable 2=${widget.text}");
    //     });
    //   }
    // });
  }
}