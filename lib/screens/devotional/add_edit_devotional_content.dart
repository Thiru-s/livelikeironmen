import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:live_like_iron_man_flutter/cubit/live_like_iron_men_cubit.dart';
import 'package:live_like_iron_man_flutter/model/add_devotional_content_response.dart';
import 'package:live_like_iron_man_flutter/model/edit_devotion_response.dart';
import 'package:live_like_iron_man_flutter/model/post_data/add_devotional_content_data.dart';
import 'package:live_like_iron_man_flutter/model/submit_devotion_response.dart';
import 'package:live_like_iron_man_flutter/utils/app_constants.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/strings.dart';
import 'package:velocity_x/velocity_x.dart';

class AddOrEditDevotionalContent extends StatefulWidget {
  final String? screenType;
  final SubmittedDevotionData? devotionData;

  const AddOrEditDevotionalContent(
      {super.key, this.screenType = "", this.devotionData});

  @override
  State<AddOrEditDevotionalContent> createState() =>
      _AddOrEditDevotionalContentState();
}

class _AddOrEditDevotionalContentState
    extends State<AddOrEditDevotionalContent> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final authorController = TextEditingController();
  final urlController = TextEditingController();
  final sculptureController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future getImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    setState(() {
      _image = image;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    getData();
    super.initState();
  }

  String? _validateTitle(String? value) {
    // RegExp regex = RegExp(r'^[a-zA-Z ]+$');
    if (titleController.text.isEmpty) {
      return Strings.pleaseEnterTitle;
    }
    // if (!regex
    //     .hasMatch(titleController.text)) {
    //   return Strings.pleaseEnterValidTitle;
    // }
    return null;
  }

  String? _validateDescription(String? value) {
    // RegExp regex = RegExp(r'^[a-zA-Z ]+$');
    if (descriptionController.text.isEmpty) {
      return Strings.pleaseEnterDescription;
    }
    // if (!regex

    return null;
  }


  String? _validateAuthor(String? value) {
    RegExp regex = RegExp(r'^[a-zA-Z ]+$');
    if (authorController.text.isEmpty) {
      return Strings.pleaseEnterAuthorName;
    }
    if (!regex
        .hasMatch(authorController.text)) {
      return Strings.pleaseEnterValidAuthorName;
    }
    return null;
  }



  String? _validateWebsite(String? value) {
    // if (value == null || value.isEmpty) {
    //   return 'Please enter website';
    // }
    // final urlRegExp = RegExp(
    //     r'^(https?:\/\/)?(((([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*))|((\d{1,3}\.){3}\d{1,3}))(:\d+)?(\/([-a-z\d%_.~+]*)*)*(\?(&?([-a-z\d%_.~+=]*)=?)*)?(#([-a-z\d_]*)?)?$',
    //     caseSensitive: false);
    // if (!urlRegExp.hasMatch(value)) {
    //   return 'Please enter a valid URL';
    // }
    // return null;

      if (value == null || value.isEmpty) {
        return 'Please enter author URL';
      }
      final urlRegExp = RegExp(
        r'^(https?:\/\/)?([\w\-]+\.)+[a-zA-Z]{2,}(\/\S*)?$',
        caseSensitive: false,
      );
      if (!urlRegExp.hasMatch(value)) {
        return 'Please enter a valid author URL';
      }
      return null;
  }

  String? _validateSculpture(String? value) {
    // if (value == null || value.isEmpty) {
    //   // return 'Please enter sculpture URL';
    //   return 'Please enter scripture URL';
    // }
    // final urlRegExp = RegExp(
    //     r'^(https?:\/\/)?(((([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+(\.([a-z]|\d|-|\.|_|~|[\u00A0-\uD7FF\uF900-\uFDCF\uFDF0-\uFFEF])+)*))|((\d{1,3}\.){3}\d{1,3}))(:\d+)?(\/([-a-z\d%_.~+]*)*)*(\?(&?([-a-z\d%_.~+=]*)=?)*)?(#([-a-z\d_]*)?)?$',
    //     caseSensitive: false);
    // if (!urlRegExp.hasMatch(value)) {
    //   return 'Please enter a valid URL';
    // }
    // return null;

    if (value == null || value.isEmpty) {
      return 'Please enter scripture';
    }
    // final urlRegExp = RegExp(
    //   r'^(https?:\/\/)?([\w\-]+\.)+[a-zA-Z]{2,}(\/\S*)?$',
    //   caseSensitive: false,
    // );
    // if (!urlRegExp.hasMatch(value)) {
    //   return 'Please enter a valid scripture URL';
    // }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: commonAppBar(
        context: context,
        data: "Devotional content",
      ),
      body: BlocConsumer<LiveLikeIronMenCubit, LiveLikeIronMenState>(
        listener: (context, state) {
          if (state.status == LiveLikeIronMenStatus.addDevotionalSuccess) {
            print("loginsuccess");

            AddDevotionalContentResponse addDevotionalContentResponse =
            state.responseData?.response as AddDevotionalContentResponse;
            showToast(
                context: context,
                message: addDevotionalContentResponse.message ?? "");
            _clearData();
            BlocProvider.of<LiveLikeIronMenCubit>(context)
                .getSubmittedDevotion();
            Navigator.of(context).pop();
            // Navigator.of(context).pop();
            //
            //
            // Navigator.pushReplacement(context,
            //     MaterialPageRoute(builder: (context) => const Welcome()));
          }
          if (state.status == LiveLikeIronMenStatus.addDevotionalError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
          }

          if (state.status == LiveLikeIronMenStatus.editDevotionSuccess) {
            print("loginsuccess");

            EditDevotionResponse editDevotionResponse =
            state.responseData?.response as EditDevotionResponse;
            showToast(
                context: context,
                message: editDevotionResponse.message ?? "");
            _clearData();
            BlocProvider.of<LiveLikeIronMenCubit>(context)
                .getSubmittedDevotion1();
            Navigator.of(context).pop();
            // Navigator.of(context).pop();
            //
            //
            // Navigator.pushReplacement(context,
            //     MaterialPageRoute(builder: (context) => const Welcome()));
          }
          if (state.status == LiveLikeIronMenStatus.editDevotionError) {
            print(state.errorData?.message);
            String message = state.errorData?.message ?? state.error ?? "";
            showToast(context: context, message: message);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(
                    height: 12,
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: _image == null
                        ? Container()

                    ///Image.asset("assets/images/post1.png")
                        : ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(
                          _image!.path,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ).pOnly(
                    left: 16,
                    right: 16,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    controller: titleController,
                    textCapitalization: TextCapitalization.sentences,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                    ],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Roboto",
                      color: AppColors.whiteColor,
                    ),
                    validator: _validateTitle,
                    cursorColor: AppColors.whiteColor,
                    decoration: const InputDecoration(
                      hintText: "Add Title...",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Roboto",
                        color: Color(0xFFCFCFCF),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.next,
                  ).pOnly(
                    left: 8,
                    right: 8,
                  ),
                  const Divider(
                    thickness: 0.3,
                    color: Color(0xFF9D9D9D),
                  ),
                  TextFormField(
                    controller: descriptionController,
                    textCapitalization: TextCapitalization.sentences,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    // Set to null to allow unlimited lines
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Roboto",
                      color: AppColors.whiteColor,
                    ),
                    validator: _validateDescription,
                    cursorColor: Colors.white,
                    decoration: const InputDecoration(
                      hintText: "Enter Devotional...",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Roboto",
                        color: Color(0xFFCFCFCF),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.next,
                  ).pOnly(
                    left: 8,
                    right: 8,
                  ),
                  const Divider(
                    thickness: 0.3,
                    color: Color(0xFF9D9D9D),
                  ),
                  TextFormField(
                    controller: authorController,
                    textCapitalization: TextCapitalization.sentences,
                    keyboardType: TextInputType.multiline,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                      ],
                    maxLines: null,
                    // Set to null to allow unlimited lines
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Roboto",
                      color: AppColors.whiteColor,
                    ),
                    validator: _validateAuthor,
                    cursorColor: Colors.white,
                    decoration: const InputDecoration(
                      hintText: "Enter Author Name",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Roboto",
                        color: Color(0xFFCFCFCF),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.next,
                  ).pOnly(
                    left: 8,
                    right: 8,
                  ),
                  const Divider(
                    thickness: 0.3,
                    color: Color(0xFF9D9D9D),
                  ),
                  TextFormField(
                    controller: urlController,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Roboto",
                      color: AppColors.whiteColor,
                    ),
                    validator:  _validateWebsite,
                    cursorColor: AppColors.whiteColor,
                    decoration: const InputDecoration(
                      hintText: "Author Website...",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Roboto",
                        color: Color(0xFFCFCFCF),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.done,
                  ).pOnly(
                    left: 8,
                    right: 8,
                  ),
                  const Divider(
                    thickness: 0.3,
                    color: Color(0xFF9D9D9D),
                  ),
                  TextFormField(
                    controller: sculptureController,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Roboto",
                      color: AppColors.whiteColor,
                    ),
                    validator: _validateSculpture,
                    cursorColor: AppColors.whiteColor,
                    decoration: const InputDecoration(
                      hintText: "Scripture",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Roboto",
                        color: Color(0xFFCFCFCF),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    textInputAction: TextInputAction.done,
                  ).pOnly(
                    left: 8,
                    right: 8,
                  ),
                  const Divider(
                    thickness: 0.3,
                    color: Color(0xFF9D9D9D),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16, right: 16, top: 16, bottom: 24),
                    child: Column(
                      children: [
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     commonText(
                        //       data: "Add Image",
                        //       fontSize: 16,
                        //       fontWeight: FontWeight.w600,
                        //       fontFamily: "Roboto",
                        //       color: Colors.white,
                        //     ),
                        //     // commonText(
                        //     //   data: "Open Gallery",
                        //     //   fontSize: 16,
                        //     //   fontWeight: FontWeight.w600,
                        //     //   fontFamily: "Roboto",
                        //     //   color: Colors.white,
                        //     // ),
                        //   ],
                        // ),
                        // const SizedBox(
                        //   height: 16,
                        // ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     GestureDetector(
                        //       onTap: getImage,
                        //       child: Container(
                        //         height: 101,
                        //         width: 101,
                        //         decoration: BoxDecoration(
                        //           borderRadius: BorderRadius.circular(10),
                        //           color: Colors.white,
                        //         ),
                        //         child: Column(
                        //           crossAxisAlignment: CrossAxisAlignment.center,
                        //           children: [
                        //             const SizedBox(
                        //               height: 20,
                        //             ),
                        //             Image.asset(
                        //               "assets/images/camera.png",
                        //               height: 28,
                        //               width: 32,
                        //             ),
                        //             const SizedBox(
                        //               height: 8,
                        //             ),
                        //             commonText(
                        //               data: "Take Photo",
                        //               fontSize: 14,
                        //               fontWeight: FontWeight.w500,
                        //               fontFamily: "Roboto",
                        //               color: const Color(0xFF717171),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //     Container(
                        //       height: 101,
                        //       width: 114,
                        //       decoration: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(10),
                        //         color: const Color(0xFFD9D9D9),
                        //       ),
                        //     ),
                        //     Container(
                        //       height: 101,
                        //       width: 114,
                        //       decoration: BoxDecoration(
                        //         borderRadius: BorderRadius.circular(10),
                        //         color: Color(0xFFD9D9D9),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        const SizedBox(
                          height: 30,
                        ),
                        gradientButton(
                            isLoading: state.status ==
                                LiveLikeIronMenStatus.addDevotionalLoading ||state.status ==
                                LiveLikeIronMenStatus.editDevotionLoading,
                            context: context,
                            labelText: "Submit",
                            onTap: () {
                              // File imageFile;
                              // if (_isValid()) {

                                if (_formKey.currentState!.validate()) {
                                  if(widget.screenType == AppConstants.editDevotionScreen){
                                    Map<String,dynamic> devotionData = {
                                      "post_id": widget.devotionData!.id.toString(),
                                      "title": titleController.text.trim().toString(),
                                      "description":descriptionController.text.toString(),
                                      "author":authorController.text.toString(),
                                      "url":urlController.text.toString(),
                                      "sculpture": sculptureController.text.toString()
                                    };
                                    BlocProvider.of<LiveLikeIronMenCubit>(context)
                                        .editDevotion(
                                        editDevotionData:devotionData);
                                  }else{
                                    AddDevotionalContentData
                                    addDevotionalContentData =
                                    AddDevotionalContentData();
                                    addDevotionalContentData.title =
                                        titleController.text.toString();
                                    addDevotionalContentData.description =
                                        descriptionController.text.toString();
                                    addDevotionalContentData.author =
                                        authorController.text.toString();
                                    addDevotionalContentData.url =
                                        urlController.text.toString();
                                    addDevotionalContentData.sculpture =
                                        sculptureController.text.toString();
                                    if (_image != null) {
                                      File file = File(_image!.path);
                                      addDevotionalContentData.imageFile = file;
                                      // Now you can use the `file` object
                                    }

                                    BlocProvider.of<LiveLikeIronMenCubit>(context)
                                        .addDevotionalContent(
                                        addDevotionalContentData);
                                  }
                                }
                              // }
                            }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _isValid() {
    bool isValid = false;
    String title = titleController.text;
    String description = descriptionController.text;
    String url = urlController.text;
    String sculpture = sculptureController.text;
    if (title.isNotEmpty) {
      if (description.isNotEmpty) {
        if (sculpture.isNotEmpty) {
          isValid = true;
          // if (_image != null) {
          //   // if(sculpture.isNotEmpty){
          //   //   isValid=true;
          //   // }else{
          //   //   showToast(context: context, message: Strings.pleaseEnterSculpture);
          //   // }
          //   isValid = true;
          // } else {
          //   showToast(context: context, message: Strings.pleaseAddImage);
          // }
        } else {
          showToast(context: context, message: Strings.pleaseEnterSculpture);
        }
      } else {
        showToast(context: context, message: Strings.pleaseEnterDescription);
      }
    } else {
      showToast(context: context, message: Strings.pleaseEnterTitle);
    }
    return isValid;
  }

  void _clearData() {
    titleController.clear();
    descriptionController.clear();
    urlController.clear();
    sculptureController.clear();
    _image = null;
    setState(() {});
  }

  void getData() {
    if (widget.devotionData != null) {
      final devotionData = widget.devotionData;
      titleController.text = devotionData!.title.toString();
      descriptionController.text = devotionData.description.toString();
      authorController.text = devotionData.author.toString();
      urlController.text = devotionData.url.toString();
      sculptureController.text = devotionData.sculpture.toString();
      // titleController.text =  devotionData.url.toString();
    }
  }
}
