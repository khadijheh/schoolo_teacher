
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';
import 'package:schoolo_teacher/features/Announcement/data/model/announcement_model.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/widget/creative_announcement_card.dart';
import 'package:schoolo_teacher/features/Announcement/presentation/bloc/announcement_bloc.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  final List<Color> _cardColors = [
    // ignore: deprecated_member_use
    primaryColor.withOpacity(0.8),
    // ignore: deprecated_member_use
    Colors.blue.withOpacity(0.8),
    // ignore: deprecated_member_use
    Colors.green.withOpacity(0.8),
    // ignore: deprecated_member_use
    Colors.orange.withOpacity(0.8),
    // ignore: deprecated_member_use
    Colors.purple.withOpacity(0.8),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AnnouncementBloc>().add(LoadAnnouncementsEvent());
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<AnnouncementModel> _filterAnnouncements(
    List<AnnouncementModel> announcements,
    String query,
  ) {
    if (query.isEmpty) return announcements;

    return announcements.where((announcement) {
      return announcement.title.toLowerCase().contains(query.toLowerCase()) ||
          announcement.description.toLowerCase().contains(
            query.toLowerCase(),
          ) ||
          announcement.typeDisplay.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocBuilder<AnnouncementBloc, AnnouncementState>(
        builder: (context, state) {
          if (state is AnnouncementLoading) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(primaryColor),
              ),
            );
          }

          if (state is AnnouncementError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(
                  color: Colors.red,
                  fontSize: SizeConfig.defualtSize! * 2,
                ),
              ),
            );
          }

          if (state is AnnouncementLoaded) {
            final filteredAnnouncements = _filterAnnouncements(
              state.announcements,
              _searchController.text,
            );

            return Column(
              children: [
               
                Padding(
                  padding: EdgeInsets.all(SizeConfig.defualtSize! * 2),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: primaryColor),
                      color: primaryColor.withOpacity(0.01),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'announcements.search_hint'.tr(),
                              hintStyle: const TextStyle(color: Colors.grey),
                              prefixIcon: Icon(
                                Icons.search,
                                color: primaryColor,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: SizeConfig.defualtSize! * 1.5,
                                horizontal: SizeConfig.defualtSize! * 1.5,
                              ),
                            ),
                            onChanged: (value) {
                              setState(() {
                                _isSearching = value.isNotEmpty;
                              });
                            },
                          ),
                        ),
                        if (_isSearching)
                          IconButton(
                            icon: Icon(Icons.clear, color: primaryColor),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _isSearching = false;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                  child: filteredAnnouncements.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                    Icons.announcement,
                                    size: SizeConfig.defualtSize! * 15,
                                    // ignore: deprecated_member_use
                                    color: primaryColor.withOpacity(0.7),
                                  )
                                  .animate(
                                    onPlay: (controller) => controller.repeat(),
                                  )
                                  .shimmer(duration: 2000.ms)
                                  .scaleXY(
                                    begin: 0.9,
                                    end: 1.1,
                                    duration: 2000.ms,
                                  ),
                              SizedBox(height: SizeConfig.defualtSize! * 2),
                              Text(
                                'announcements.no_announcements'.tr(),
                                style: TextStyle(
                                  fontSize: SizeConfig.defualtSize! * 2.5,
                                  // ignore: deprecated_member_use
                                  color: primaryColor.withOpacity(0.8),
                                ),
                              ).animate().fadeIn(delay: 300.ms),
                            ],
                          ),
                        )
                      : AnimationLimiter(
                          child: ListView.builder(
                            padding: EdgeInsets.only(
                              bottom: SizeConfig.screenHeight! / 40,
                            ),
                            itemCount: filteredAnnouncements.length,
                            itemBuilder: (context, index) {
                              final announcement = filteredAnnouncements[index];
                              final cardColor =
                                  _cardColors[index % _cardColors.length];
                              final darkerColor = Color.lerp(
                                cardColor,
                                Colors.black,
                                0.1,
                              )!;

                              return AnimationConfiguration.staggeredList(
                                position: index,
                                duration: const Duration(milliseconds: 375),
                                child: SlideAnimation(
                                  verticalOffset: 50.0,
                                  child: FadeInAnimation(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal:
                                            SizeConfig.defualtSize! * 1.5,
                                        vertical: SizeConfig.defualtSize! * 0.25,
                                      ),
                                      child: CreativeAnnouncementCard(
                                        announcement: announcement,
                                        cardColor: cardColor,
                                        darkerColor: darkerColor,
                                      ).animate().flip(),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            );
          }

          return Center(
            child: Text(
              'No data available',
              style: TextStyle(
                color: primaryColor,
                fontSize: SizeConfig.screenWidth! / 15,
              ),
            ),
          );
        },
      ),
    );
  }
}
