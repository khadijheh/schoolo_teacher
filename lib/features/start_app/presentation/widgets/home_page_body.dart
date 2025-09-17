import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:schoolo_teacher/app_state.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/core/widgets/build_drawer.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/bloc/announcement_bloc.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/pages/Announcements_screen.dart';
import 'package:schoolo_teacher/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:schoolo_teacher/features/auth/data/models/auth_model.dart';
import 'package:schoolo_teacher/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:schoolo_teacher/features/schedule/presentation/pages/schedule_page.dart';
import 'package:schoolo_teacher/features/subject/presentation/pages/subject_view.dart';
import 'package:schoolo_teacher/features/profile/presentation/page/profile_page.dart';
import 'package:schoolo_teacher/injection_containe.dart';

class HomePageBody extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  final TeacherModel? teacher;
  final AuthLocalDataSource? authLocalDataSource;
  const HomePageBody({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
    this.teacher,
    this.authLocalDataSource,
  });

  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  final NotchBottomBarController _controller = NotchBottomBarController(
    index: 0,
  );
  String? selectedSubject;
  String? selectedClass;
  String? selectedSection;
  final GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();
  int maxCount = 4;
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get isProfilePage => _currentPage == 3;
  @override
  Widget build(BuildContext context) {
    final double topSectionHeight = SizeConfig.screenHeight! / 5;
    bool isProfilePage = _currentPage == 3;

    final List<Widget> bottomBarPages =
        [
              Consumer<AppState>(
                builder: (context, appState, child) {
                  return SubjectView();
                },
              ),
              Consumer<AppState>(
                builder: (context, appState, child) {
                  return BlocProvider(
                    create: (context) => getIt<ScheduleBloc>(),
                    child: SchedulePage(),
                  );
                },
              ),
              Consumer<AppState>(
                builder: (context, appState, child) {
                  return BlocProvider.value(
                    value: getIt<AnnouncementBloc>(),
                    child: AnnouncementsScreen(),
                  );
                },
              ),

              Consumer<AppState>(
                builder: (context, appState, child) {
                  return ProfilePage();
                },
              ),
            ]
            .map(
              (page) => isProfilePage
                  ? page
                  : Padding(
                      padding: EdgeInsets.only(top: topSectionHeight),
                      child: page,
                    ),
            )
            .toList();

    return Scaffold(
      key: key,
      drawer: BuildDrawer(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
        schoolName: widget.teacher?.fullName,
        authLocalDataSource: widget.authLocalDataSource,
      ),

      extendBody: true,
      body: Scaffold(
        body: Stack(
          children: [
            PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: bottomBarPages,
            ),

            // if (!isProfilePage) ...[
            //   Container(
            //     height: SizeConfig.screenHeight! / 5,
            //     width: double.infinity,
            //     decoration: BoxDecoration(
            //       boxShadow: [
            //         BoxShadow(
            //           // ignore: deprecated_member_use
            //           color: Colors.black.withOpacity(0.5),
            //           blurRadius: 10,
            //           spreadRadius: 2,
            //         ),
            //       ],
            //       color: primaryColor,
            //       borderRadius: BorderRadius.only(
            //         bottomLeft: Radius.circular(50),
            //         bottomRight: Radius.circular(50),
            //       ),
            //     ),
            //   ),
            //   Positioned(
            //     left: SizeConfig.screenWidth! / 45,
            //     top: SizeConfig.screenHeight! / 30,
            //     child: IconButton(
            //       onPressed: () {
            //         key.currentState?.openDrawer();
            //       },
            //       icon: Image.asset(
            //         'images/left_panel_open.png',
            //         width: SizeConfig.screenWidth! / 10,
            //         height: SizeConfig.screenWidth! / 10,
            //       ),
            //     ),
            //   ),
            //   Positioned(
            //     left: SizeConfig.screenWidth! / 6,
            //     top: SizeConfig.screenHeight! / 14,
            //     child: IconButton(
            //       onPressed: () {},
            //       icon: CircleAvatar(
            //         backgroundColor: whiteColor,
            //         radius: 40,
            //         child: Icon(
            //           Icons.person,
            //           size: SizeConfig.screenWidth! / 8,
            //           color: primaryColor,
            //         ),
            //       ),
            //     ),
            //   ),
            //   Positioned(
            //     left: SizeConfig.screenWidth! / 2.4,
            //     top: SizeConfig.screenHeight! / 8,
            //     child: Text(
            //       widget.teacher?.fullName ?? "",
            //       style: TextStyle(
            //         fontSize: SizeConfig.screenWidth! / 14,
            //         color: whiteColor,
            //         fontWeight: FontWeight.bold,
            //       ),
            //     ),
            //   ),
            //   Positioned(
            //     left: SizeConfig.screenWidth! / 1.3,
            //     top: SizeConfig.screenHeight! / 18,
            //     child: Text(
            //       "SCHOOLO",
            //       style: TextStyle(
            //         fontWeight: FontWeight.bold,
            //         fontSize: SizeConfig.screenWidth! / 23,
            //         color: secondaryColor,
            //       ),
            //     ),
            //   ),

            // ],
            if (!isProfilePage) ...[
              Container(
                height: SizeConfig.screenHeight! / 4.8, // زيادة الطول قليلاً
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    // ignore: deprecated_member_use
                    colors: [primaryColor, primaryColor.withOpacity(0.85)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 3,
                      offset: Offset(0, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -20,
                      right: -20,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -30,
                      left: -30,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: secondaryColor.withOpacity(0.15),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 30,
                      left: SizeConfig.screenWidth! / 3,
                      child: Icon(
                        Icons.auto_stories,
                        size: 28,
                        color: whiteColor.withOpacity(0.2),
                      ),
                    ),
                    Positioned(
                      top: 70,
                      right: SizeConfig.screenWidth! / 4,
                      child: Icon(
                        Icons.science,
                        size: 24,
                        color: whiteColor.withOpacity(0.2),
                      ),
                    ),

                    Positioned(
                      bottom: 20,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 8,
                        margin: EdgeInsets.symmetric(horizontal: 40),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          gradient: LinearGradient(
                            colors: [
                              secondaryColor.withOpacity(0.4),
                              Colors.transparent,
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  // ignore: deprecated_member_use
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      // ignore: deprecated_member_use
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    key.currentState?.openDrawer();
                                  },
                                  icon: Image.asset(
                                    'images/left_panel_open.png',
                                    width: SizeConfig.screenWidth! / 12,
                                    height: SizeConfig.screenWidth! / 12,
                                    color: whiteColor,
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: whiteColor.withOpacity(0.3),
                                  ),
                                ),
                                child: Text(
                                  "SCHOOLO",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: SizeConfig.screenWidth! / 22,
                                    color: whiteColor,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          VerticalSpace(0.7),
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  width: SizeConfig.screenWidth! / 6,
                                  height: SizeConfig.screenWidth! / 6,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      colors: [
                                        whiteColor.withOpacity(0.3),
                                        secondaryColor.withOpacity(0.3),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    border: Border.all(
                                      color: whiteColor.withOpacity(0.4),
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.school,
                                    size: SizeConfig.screenWidth! / 10,
                                    color: whiteColor.withOpacity(0.8),
                                  ),
                                ),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: secondaryColor,
                                      size: SizeConfig.screenWidth! / 35,
                                    ),
                                    HorizontalSpace(0.5),
                                    Icon(
                                      Icons.star,
                                      color: secondaryColor,
                                      size: SizeConfig.screenWidth! / 35,
                                    ),
                                    HorizontalSpace(0.5),
                                    Icon(
                                      Icons.star,
                                      color: secondaryColor,
                                      size: SizeConfig.screenWidth! / 35,
                                    ),
                                    HorizontalSpace(0.5),
                                    Icon(
                                      Icons.star,
                                      color: secondaryColor,
                                      size: SizeConfig.screenWidth! / 35,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),

      bottomNavigationBar: AnimatedNotchBottomBar(
        notchBottomBarController: _controller,

        showLabel: true,
        shadowElevation: 15,
        kBottomRadius: 32.0,
        notchColor: primaryColor,
        removeMargins: false,
        bottomBarWidth: MediaQuery.of(context).size.width * 0.9,
        durationInMilliSeconds: 600,
        itemLabelStyle: TextStyle(
          // fontSize: SizeConfig.defualtSize!*4,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              blurRadius: 2,
              // ignore: deprecated_member_use
              color: blockColor.withOpacity(0.3),
              offset: Offset(1, 1),
            ),
          ],
        ),
        elevation: 1,
        bottomBarItems: [
          BottomBarItem(
            itemLabelWidget: Text(
              'home'.tr(),
              style: TextStyle(
                color: primaryColor,
                fontSize: SizeConfig.defualtSize! * 1.5,
              ),
            ),
            inActiveItem: Icon(Icons.home, color: primaryColor),
            activeItem: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [secondaryColor, primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: secondaryColor.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              padding: EdgeInsets.all(8),
              child: Icon(Icons.home, color: whiteColor),
            ),
          ),
          BottomBarItem(
            itemLabelWidget: Text(
              'schedule'.tr(),
              style: TextStyle(
                color: primaryColor,
                fontSize: SizeConfig.defualtSize! * 1.3,
              ),
            ),
            inActiveItem: Icon(Icons.calendar_today, color: primaryColor),
            activeItem: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [secondaryColor, primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: secondaryColor.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              padding: EdgeInsets.all(8),
              child: Icon(Icons.calendar_today, color: whiteColor),
            ),
          ),
          BottomBarItem(
            inActiveItem: Icon(
              Icons.notifications_active_outlined,
              color: primaryColor,
            ),
            activeItem: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [secondaryColor, primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: [whiteColor, secondaryColor],
                    stops: [0.0, 1.0],
                  ).createShader(bounds);
                },
                child: Icon(
                  Icons.notifications_active_outlined,
                  size: SizeConfig.screenWidth! / 15,
                  color: whiteColor,
                ),
              ),
            ),
            itemLabelWidget: Text(
              'notifications'.tr(),
              style: TextStyle(
                color: primaryColor,
                fontSize: SizeConfig.defualtSize! * 1.3,
              ),
            ),
          ),
          BottomBarItem(
            inActiveItem: Icon(Icons.person, color: primaryColor),
            activeItem: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [secondaryColor, primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: [whiteColor, whiteColor],
                    stops: [0.0, 1.0],
                  ).createShader(bounds);
                },
                child: Icon(
                  Icons.person,
                  size: SizeConfig.screenWidth! / 15,
                  color: whiteColor,
                ),
              ),
            ),
            itemLabelWidget: Text(
              "profilebotton".tr(),
              style: TextStyle(
                color: primaryColor,
                fontSize: SizeConfig.defualtSize! * 1.1,
              ),
            ),
          ),
        ],
        onTap: (index) {
          setState(() => _currentPage = index);
          _pageController.animateToPage(
            index,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        },
        kIconSize: SizeConfig.screenWidth! / 15,
      ),
    );
  }
}
