import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.profileImageUrl = '',
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    Widget leading;
    if (icon != null) {
      leading = icon!;
    } else if (imageUrl != null && imageUrl!.startsWith('http')) {
      leading = Image.network(
        imageUrl!,
        width: 44.r,
        height: 44.r,
        fit: BoxFit.cover,
      );
    } else {
      leading = Image.asset(
        imageUrl ?? 'assets/images/owl.jpg',
        width: 44.r,
        height: 44.r,
        fit: BoxFit.cover,
      );
    }

    return InkWell(
      onTap: atProfile
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(
                    userName: name,
                    postContent: description,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl ?? '',
                    profileImageUrl: profileImageUrl,
                  ),
                ),
              );
            },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            leading,
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  CustomText(
                    text: post,
                    fontSize: 13.sp,
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: 12.sp,
                    color: Colors.grey,
                    fontstyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    CustomText(
                      text: date,
                      fontSize: 12.sp,
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}