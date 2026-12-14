import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';

void main() => runApp(const AntipuestoFacebook());

class AntipuestoFacebook extends StatelessWidget {
  const AntipuestoFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWideScreen = constraints.maxWidth > 600;

        return Center(
          child: SizedBox(
            width: isWideScreen ? 1440 : constraints.maxWidth,
            child: ScreenUtilInit(
              designSize: const Size(1440, 900),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, child) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  title: 'Antipuesto Facebook',
                  initialRoute: '/home',
                  routes: {
                    '/home': (context) => const HomeScreen(),
                    '/newsfeed': (context) => const NewsFeedScreen(),
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}