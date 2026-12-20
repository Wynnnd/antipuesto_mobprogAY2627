import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_text.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.onMoreTap,
  });

  final String name;
  final String post;
  final String description;
  final VoidCallback? onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15.r),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.person,
            size: 50.r,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 20.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: 'Posted: $post',
                  fontSize: 13.sp,
                  color: Colors.black,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black,
                  fontstyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onMoreTap,
            icon: const Icon(Icons.more_horiz),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}