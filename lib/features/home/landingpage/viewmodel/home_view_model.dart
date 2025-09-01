import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/widgets/youtube_player_widget.dart';
import '../../../../main.dart'; // Import for navigatorKey

/// Home page state 
class HomeState {
  final int currentPageIndex;

  HomeState({
    this.currentPageIndex = 0,
  });

  HomeState copyWith({
    int? currentPageIndex,
  }) {
    return HomeState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
    );
  }
}

/// View model for the home page following MVVM pattern
class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel() : super(HomeState());
  
  /// Page controller for vertical page view
  final pageViewController = PageController();
  
  /// Changes the page index
  void setPageIndex(int index) {
    state = state.copyWith(currentPageIndex: index);
    pageViewController.jumpToPage(index);
  }
  
  /// Webinar registration URL
  static const String webinarUrl = 'https://webinarkit.com/webinar/registration/6480bea54d8563a46bae08fd';
  
  /// Legacy YouTube video ID (not used currently)
  static const String demoVideoId = 'dQw4w9WgXcQ';
  
  /// Opens YouTube video dialog - this is kept for future use with demo videos
  void showYoutubeVideo(BuildContext context, {String? videoId}) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            Container(
              height: 230,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: FlutterFlowYoutubePlayer(
                  url: videoId ?? demoVideoId,
                  autoPlay: true,
                  showControls: true,
                  showFullScreen: true,
                  pauseOnNavigate: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Watch webinar action - launches external webinar registration page
  Future<void> watchWebinar({BuildContext? context}) async {
    try {
      final url = Uri.parse(webinarUrl);
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        debugPrint('Could not launch $url');
      }
    } catch (e) {
      debugPrint('Error launching webinar URL: $e');
    }
  }

  /// Navigate to membership page
  void navigateToMembership(BuildContext context) {
    // Navigation implementation
  }

  /// Call the support phone number
  Future<void> callSupport(String phoneNumber) async {
    final url = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  /// Get started action - navigates to signup page
  void getStarted({BuildContext? context}) {
    // Use provided context if available, otherwise use global navigator
    if (context != null) {
      Navigator.pushNamed(context, '/signup');
    } else {
      navigatorKey.currentState?.pushNamed('/signup');
    }
  }
  
  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }
}

/// Provider for HomeViewModel
final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((ref) {
  return HomeViewModel();
});
