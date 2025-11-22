import 'package:flutter/material.dart';
import 'package:flutter_model_1/model/postModel.dart';
import 'package:flutter_model_1/postApi/postApi.dart';

class postWidget extends StatelessWidget {
  const postWidget({super.key});

  Widget buildPost(Post post) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('User ID: ${post.userId}'),
      Text('ID: ${post.id}'),
      Text('Title: ${post.title}'),
      Text('Body: ${post.body}'),
    ],
  );
}

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Post>>(
      future: fetchPosts(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final post = snapshot.data![index];

              return buildPost(post);
            },
          );
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        return CircularProgressIndicator();
      },
    );
  }
}
