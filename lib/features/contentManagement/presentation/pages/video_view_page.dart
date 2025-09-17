import 'package:flutter/material.dart';
import 'package:schoolo_teacher/core/utils/constants.dart';
import 'package:schoolo_teacher/core/widgets/space_widget.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class VideoViewerPage extends StatefulWidget {
  final String videoUrl;
  const VideoViewerPage({super.key, required this.videoUrl});

  @override
  State<VideoViewerPage> createState() => _VideoViewerPageState();
}

class _VideoViewerPageState extends State<VideoViewerPage> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = true;
  String? _errorMessage;
  bool isFullScreen = false;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      String videoUrl = widget.videoUrl;

      // تصحيح عنوان localhost للأجهزة المختلفة
      if (videoUrl.contains('127.0.0.1') || videoUrl.contains('localhost')) {
        videoUrl = videoUrl.replaceAll('127.0.0.1:8000', base);
        videoUrl = videoUrl.replaceAll('localhost:8000', base);
      }

      // إذا كان الرابط يستخدم HTTP، حاول تحويله إلى HTTPS (إذا كان متاحًا)
            _videoPlayerController = VideoPlayerController.network(videoUrl);


      debugPrint('Loading video from: $videoUrl');

      // إضافة مستمع لتحديث الواجهة عند تغيير حالة الفيديو
      _videoPlayerController.addListener(() {
        if (_videoPlayerController.value.hasError) {
          setState(() {
            _errorMessage =
                _videoPlayerController.value.errorDescription ??
                'Unknown error';
            _isLoading = false;
          });
        }
      });

      // انتظر حتى يتم تهيئة المتحكم مع تحديد مهلة
      await _videoPlayerController.initialize().timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Timeout while initializing video');
        },
      );

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        showControlsOnInitialize: false,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.blue,
          handleColor: Colors.blueAccent,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey,
        ),
        placeholder: Container(
          color: Colors.black,
          child: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),
        ),
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 50),
                const SizedBox(height: 16),
                const Text(
                  'فشل تحميل الفيديو',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  errorMessage,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                      VerticalSpace(1),
                ElevatedButton(
                  onPressed: _initializePlayer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        },
      );

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error initializing video player: $e');
      setState(() {
        _isLoading = false;
        _errorMessage =
            'خطأ في تحميل الفيديو: $e\n\n'
            'تأكد من: \n'
            '1. أن الخادم يعمل\n'
            '2. إضافة usesCleartextTraffic في AndroidManifest.xml\n'
            '3. الاتصال بالإنترنت';
      });
    }
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isFullScreen
          ? null
          : AppBar(
              title: const Text('مشغل الفيديو'),
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _initializePlayer,
                  tooltip: 'إعادة تحميل الفيديو',
                ),
              ],
            ),
      backgroundColor: Colors.black,
      body: WillPopScope(
        onWillPop: () async {
          // الخروج من وضع الملء الشاشة عند الضغط على زر الرجوع
          if (_chewieController?.isFullScreen == true) {
            _chewieController?.exitFullScreen();
            return false;
          }
          return true;
        },
        child: _isLoading
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'جاري تحميل الفيديو...',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              )
            : _errorMessage != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 50,
                      ),
                      VerticalSpace(1),
                      const Text(
                        'عفواً، لا يمكن تشغيل الفيديو',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      VerticalSpace(1),
                      Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      VerticalSpace(1),
                      ElevatedButton(
                        onPressed: _initializePlayer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Retry'),
                      ),
                      VerticalSpace(1),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text(
                          'Back',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : Chewie(controller: _chewieController!),
      ),
    );
  }
}
