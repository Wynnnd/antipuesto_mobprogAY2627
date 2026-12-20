import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _liked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  Widget _buildImage(String src, {double? height}) {
    if (src.trim().isEmpty) return const SizedBox.shrink();
    final isNet = src.startsWith('http://') || src.startsWith('https://');
    return isNet
        ? Image.network(src, width: double.infinity, height: height, fit: BoxFit.cover)
        : Image.asset(src, width: double.infinity, height: height, fit: BoxFit.cover);
  }

  Widget _buildAvatar() {
    final src = widget.profileImageUrl.trim();
    if (src.isEmpty) {
      return CircleAvatar(
        radius: 22.r,
        child: Icon(Icons.person, size: 22.r),
      );
    }
    final provider = (src.startsWith('http://') || src.startsWith('https://'))
        ? NetworkImage(src)
        : AssetImage(src) as ImageProvider;
    return CircleAvatar(radius: 22.r, backgroundImage: provider);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: 20.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(widget.imageUrl, height: 240.h),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  _buildAvatar(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 18.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: 13.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 4.w),
                            Icon(Icons.public, size: 15.sp, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            SizedBox(height: 14.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: CustomText(
                text: widget.postContent,
                fontSize: 17.sp,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20.h),
            const Divider(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      Icons.thumb_up,
                      color: _liked ? FB_PRIMARY : FB_DARK_PRIMARY,
                    ),
                    label: CustomText(
                      text: _likes > 0 ? '$_likes' : 'Like',
                      fontSize: 13.sp,
                      color: _liked ? FB_PRIMARY : FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 13.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 13.sp,
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}