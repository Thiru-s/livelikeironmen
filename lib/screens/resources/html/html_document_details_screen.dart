// import 'package:flutter/material.dart';
// import 'package:live_like_iron_man_flutter/model/get_document_detail_response.dart';
// import 'package:live_like_iron_man_flutter/model/get_html_doc_detail_response.dart';
// import 'package:live_like_iron_man_flutter/utils/color.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_appbar1.dart';
// import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
// import 'package:live_like_iron_man_flutter/utils/ui_helper.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// class HtmlDocumentDetailsScreen extends StatefulWidget {
//   final String title;
//   final HtmlDocumentDetail documentDetail;
//   const HtmlDocumentDetailsScreen({super.key,required this.title,
//     required this.documentDetail});
//
//   @override
//   State<HtmlDocumentDetailsScreen> createState() => _HtmlDocumentDetailsScreenState();
// }
//
// class _HtmlDocumentDetailsScreenState extends State<HtmlDocumentDetailsScreen> {
//
//   late WebViewController controller;
//
//   @override
//   void initState() {
//     controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(const Color(0x00000000))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             // Update loading bar.
//           },
//           onPageStarted: (String url) {},
//           onPageFinished: (String url) {},
//           onHttpError: (HttpResponseError error) {},
//           onWebResourceError: (WebResourceError error) {},
//           onNavigationRequest: (NavigationRequest request) {
//             if (request.url.startsWith('https://www.youtube.com/')) {
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse('https://flutter.dev'));    super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:AppColors.bgColor,
//       appBar:  CustomAppBar1(title: widget.documentDetail.subCategoryTitle.toString(),),
//       body: SingleChildScrollView(
//         child: WebViewWidget(controller: controller),
//       ),
//     );
//   }
// }
