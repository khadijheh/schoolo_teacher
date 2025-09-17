import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/utils/size_config.dart';

class MediaSelectionButtons extends StatelessWidget {
  final VoidCallback onPickFromGallery;
  final VoidCallback onPickVideos;
  final VoidCallback onPickFiles;

  const MediaSelectionButtons({
    super.key,
    required this.onPickFromGallery,
    required this.onPickVideos,
    required this.onPickFiles,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'content.add_media'.tr(),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: SizeConfig.screenWidth! / 22,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMediaButton(
              icon: Icons.photo_library_rounded,
              label: 'content.gallery'.tr(),
              onPressed: onPickFromGallery,
            ),
            _buildMediaButton(
              icon: Icons.video_library_rounded,
              label: 'content.videos'.tr(),
              onPressed: onPickVideos,
            ),
            _buildMediaButton(
              icon: Icons.insert_drive_file_rounded,
              label: 'content.files'.tr(),
              onPressed: onPickFiles,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMediaButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        FloatingActionButton(
          heroTag: label,
          mini: true,
          backgroundColor: primaryColor.withOpacity(0.1),
          onPressed: onPressed,
          child: Icon(icon, color: primaryColor),
        ).animate().scale(delay: 100.ms),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: SizeConfig.screenWidth! / 26,
            color: primaryColor,
          ),
        ),
      ],
    );
  }
}