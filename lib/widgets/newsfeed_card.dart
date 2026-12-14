import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtil = ScreenUtil();

    return Card(
      margin: EdgeInsets.all(screenUtil.setSp(10)),
      child: Padding(
        padding: EdgeInsets.all(screenUtil.setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(screenUtil),
            SizedBox(height: screenUtil.setHeight(5)),
            CustomText(
              text: postContent,
              fontSize: screenUtil.setSp(12),
              color: Colors.black,
            ),
            SizedBox(height: screenUtil.setHeight(5)),
            hasImage
                ? const Placeholder()
                : SizedBox(height: screenUtil.setHeight(1)),
            _buildActionRow(screenUtil),
            _buildCommentPrompt(screenUtil),
            SizedBox(height: screenUtil.setHeight(10)),
            CustomText(
              text: 'View comments',
              fontSize: screenUtil.setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ScreenUtil screenUtil) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Icon(Icons.person),
        SizedBox(width: screenUtil.setWidth(10)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: userName,
              fontSize: screenUtil.setSp(15),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(
                  text: date,
                  fontSize: screenUtil.setSp(12),
                  color: Colors.grey,
                ),
                SizedBox(width: screenUtil.setWidth(3)),
                Icon(
                  Icons.public,
                  color: Colors.grey,
                  size: screenUtil.setSp(15),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        const Icon(Icons.more_horiz),
      ],
    );
  }

  Widget _buildActionRow(ScreenUtil screenUtil) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionButton(
          screenUtil: screenUtil,
          icon: Icons.thumb_up,
          label: numOfLikes.toString(),
          onPressed: () {
            debugPrint('Liked');
          },
        ),
        _buildActionButton(
          screenUtil: screenUtil,
          icon: Icons.comment,
          label: 'Comment',
          onPressed: () {},
        ),
        _buildActionButton(
          screenUtil: screenUtil,
          icon: Icons.redo,
          label: 'Share',
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required ScreenUtil screenUtil,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: FB_DARK_PRIMARY),
      label: CustomText(
        text: label,
        fontSize: screenUtil.setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }

  Widget _buildCommentPrompt(ScreenUtil screenUtil) {
    return Row(
      children: [
        const Icon(Icons.person),
        SizedBox(width: screenUtil.setWidth(10)),
        Container(
          padding: EdgeInsets.fromLTRB(screenUtil.setSp(10), 0, 0, 0),
          alignment: Alignment.centerLeft,
          height: screenUtil.setHeight(25),
          width: screenUtil.setWidth(330),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.all(
              Radius.circular(screenUtil.setSp(10)),
            ),
          ),
          child: CustomText(
            text: 'Write a comment...',
            fontSize: screenUtil.setSp(11),
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}