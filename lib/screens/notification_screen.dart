import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: 1.sw,
      child: Column(
        children: [
          notif.NotificationTile(
            name: 'Test',
            post: 'Post',
            description: 'Description',
            onMoreTap: () {
              // Handle more options tap
            },
          ),
          const Divider(),
        ],
      ),
    );
  }
}