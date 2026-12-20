import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String? imageUrl;
  final String? profileImageUrl;

  Widget _buildAvatar() {
    final src = profileImageUrl?.trim() ?? '';
    if (src.isEmpty) {
      return const CircleAvatar(child: Icon(Icons.person));
    }
    final provider = src.startsWith('http')
        ? NetworkImage(src)
        : AssetImage(src) as ImageProvider;
    return CircleAvatar(backgroundImage: provider);
  }

  Widget _buildPostImage() {
    final src = imageUrl?.trim() ?? '';
    if (src.isEmpty) return const SizedBox.shrink();

    final image = src.startsWith('http')
        ? Image.network(src, width: double.infinity, height: 200.h, fit: BoxFit.cover)
        : Image.asset(src, width: double.infinity, height: 200.h, fit: BoxFit.cover);

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: image,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildAvatar(),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: 15.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: date,
                      fontSize: 12.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),
            _buildPostImage(),
            SizedBox(height: 10.h),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('$numOfLikes Likes'),
                const Text('Comment'),
                const Text('Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}