import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Post1page extends StatefulWidget {
  final String postId;
  const Post1page({super.key, required this.postId});

  @override
  State<Post1page> createState() => _Post1pageState();
}

class _Post1pageState extends State<Post1page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Post ${widget.postId}')),
      body: Center(child: Text('Displaying post ${widget.postId}')),
    );
  }
}
