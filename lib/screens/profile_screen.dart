import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: CustomText(
            text: 'Cyrus Robles',
            fontSize: 20.sp,
            color: const Color(0xFF1877F2),
            fontWeight: FontWeight.bold,
          ),
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverToBoxAdapter(child: _header()),
          ],
          body: TabBarView(
            children: [
              SingleChildScrollView(child: _posts()),
              SingleChildScrollView(child: about()),
              _photos(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 200.h,
              width: 1.sw,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://picsum.photos/id/1018/900/400'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 16.w,
              bottom: -45.r,
              child: CircleAvatar(
                radius: 52.r,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 48.r,
                  backgroundImage: const NetworkImage(
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 54.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Cyrus Rj Robles',
                fontSize: 22.sp,
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  CustomText(
                    text: '1M',
                    fontSize: 15.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: 'followers',
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: '·',
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(width: 8.w),
                  CustomText(
                    text: '1',
                    fontSize: 15.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: 4.w),
                  CustomText(
                    text: 'following',
                    fontSize: 15.sp,
                    color: Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonType: 'elevated',
                      buttonName: 'Follow',
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CustomButton(
                      buttonType: 'outlined',
                      buttonName: 'Message',
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const TabBar(
          tabs: [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
      ],
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        ),
        PostCard(
          userName: 'Cyrus Rj Robles',
          postContent: 'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/owl.jpg',
          profileImageUrl: 'assets/images/owl.jpg',
        ),
      ],
    );
  }

  Widget about() {
    return Column(
      children: [
        const CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        const CustomInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2001',
          icon: Icon(Icons.favorite, size: 35.sp),
        ),
      ],
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://picsum.photos/id/237/400/400',
          fit: BoxFit.cover,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/id/1025/400/400',
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage('https://picsum.photos/id/1074/400/400'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}