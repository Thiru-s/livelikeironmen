import 'package:flutter/material.dart';
import 'package:live_like_iron_man_flutter/model/get_document_detail_response.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';



class DocumentDetails extends StatefulWidget {
  final String title;
  final DocumentDetail documentDetail;
  const DocumentDetails({super.key,required this.title,
    required this.documentDetail});

  @override
  State<DocumentDetails> createState() => _DocumentDetailsState();
}

class _DocumentDetailsState extends State<DocumentDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.bgColor,
      appBar:  CustomAppBar1(title: widget.documentDetail.subTitle.toString(),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 18, right: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: MediaQuery.of(context).size.height / 1.35,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Expanded(
                     //   child: SfPdfViewer.network("https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf"),
                     //    child: SfPdfViewer.network("https://ntslibrary.com/PDF%20Books/Brief%20Bible%20History%20-%20Machen.pdf"),
                        child: SfPdfViewer.network(widget.documentDetail.documentUrl.toString()),
                      ),
                    ],
                  ),
                ),
              ),
              UiHelper.verticalSpace(height: 13),
              // largeText16(context, "Credits: ${widget.documentDetail.credits.toString()}"),
              largeText16(context, "Credits: \n${widget.documentDetail.credits.toString()}"),
              // UiHelper.verticalSpace(height: 8),
              // mediumText14(context, 'Online Christian Library of Virtual Theological Resources'),
            ],
          ),
        ),
      ),
    );
  }
}
