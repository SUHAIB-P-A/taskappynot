import 'package:flutter/material.dart';
import '../models/post.dart';

class PostTile extends StatelessWidget {
  final PostData post;
  final VoidCallback onTap;
  const PostTile({super.key, required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        post.title ?? "No Title",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        post.body ?? "No Body",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }
}
