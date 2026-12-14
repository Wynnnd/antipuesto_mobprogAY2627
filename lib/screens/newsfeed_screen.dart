import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedPost {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  const NewsFeedPost({
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
  });
}

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<NewsFeedPost> _posts = [
    NewsFeedPost(
      userName: 'Cyrus Robles',
      postContent: 'Kamusta',
      numOfLikes: 100,
      date: 'October 11',
    ),
    NewsFeedPost(
      userName: 'Roben Juanatas',
      postContent: 'Kicking off the holiday season with ICpEP-NCR!',
      numOfLikes: 200,
      hasImage: true,
      date: 'December 2',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.postContent,
          numOfLikes: post.numOfLikes,
          hasImage: post.hasImage,
          date: post.date,
        );
      },
    );
  }
}