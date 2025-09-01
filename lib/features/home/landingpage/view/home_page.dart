import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gitbizcreditsapp/core/themes/app_theme.dart';
import 'package:gitbizcreditsapp/features/home/landingpage/viewmodel/home_view_model.dart';
import 'package:gitbizcreditsapp/features/home/landingpage/widgets/cta_button_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/youtube_player_widget.dart';

/// The main home page widget
class HomePage extends ConsumerStatefulWidget {
  static const String routeName = '/home';
  static const String routePath = '/home';

  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(homeViewModelProvider.notifier);
    // We can use state for future features like showing loading indicators, etc.
    // final state = ref.watch(homeViewModelProvider);
    
    return YoutubeFullScreenWrapper(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: PageView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: viewModel.pageViewController,
                    scrollDirection: Axis.vertical,
                    children: [
                      _buildHomeContent(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  /// Builds the main content of the home page
  Widget _buildHomeContent() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: AppColors.blueGradient,
          begin: AlignmentDirectional(0, -1),
          end: AlignmentDirectional(0, 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 50, 20, 0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildNavHeader(),
              const SizedBox(height: 5),
              _buildHeroSection(),
              const SizedBox(height: 25),
              _buildVideoSection(context),
              const SizedBox(height: 22),
              _buildBenefitsSection(context),
              _buildFundingSection(),
              _buildAsSeenOnSection(),
              _buildTargetAudienceSection(),
              _buildCallToActionSection(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the navigation header with "Home", "Membership", "Login"
  Widget _buildNavHeader() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {},
          child: Text(
            'Getbiz',
            style: GoogleFonts.readexPro(
              fontWeight: FontWeight.normal,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ),
        InkWell(
          onTap: () => Navigator.pushNamed(context, '/signup'),
          child: Text(
            'Sign Up',
            style: GoogleFonts.readexPro(
              fontWeight: FontWeight.normal,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ),
        InkWell(
          onTap: () => Navigator.pushNamed(context, '/login'),
          child: Text(
            'Login',
            style: GoogleFonts.readexPro(
              fontWeight: FontWeight.normal,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ).animate().fade(
      duration: 300.ms,
      delay: 100.ms,
    ).moveX(
      begin: -50,
      end: 0,
      duration: 400.ms,
      curve: Curves.easeOut,
    );
  }

  /// Builds the hero section with heading and subheading
  Widget _buildHeroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            Flexible(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Getbiz',
                        style: GoogleFonts.readexPro(
                          fontSize: 30,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Credit',
                        style: GoogleFonts.readexPro(
                          fontSize: 30,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF0C3379),
                        ),
                      ),
                    ],
                  ).animate().fade(
                    duration: 400.ms,
                  ).moveX(
                    begin: -100,
                    end: 0,
                    duration: 400.ms,
                    curve: Curves.easeOut,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Discover How to Unlock \$100K+ in Business Credit\nWithout Using Your SSN',
                    style: GoogleFonts.readexPro(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ).animate().fade(
                    duration: 400.ms,
                    delay: 200.ms,
                  ).moveX(
                    begin: -100,
                    end: 0,
                    duration: 400.ms,
                    delay: 200.ms,
                    curve: Curves.easeOut,
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: Text(
                      "Join us for an exclusive online event, where we'll dive into the strategies and the best practices for building strong business credit.",
                      style: GoogleFonts.readexPro(
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: CtaButtonWidget(
                      buttonText: 'Get Started',
                      onPressed: () => ref.read(homeViewModelProvider.notifier).getStarted(context: context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CtaButtonWidget(
                      buttonText: 'Watch Our Webinar',
                      onPressed: () => ref.read(homeViewModelProvider.notifier).watchWebinar(),
                    ),
                  ),
                ],
              ).animate().fade(
                    duration: 400.ms,
                    delay: 300.ms,
                  ).moveY(
                    begin: 50,
                    end: 0,
                    duration: 500.ms,
                    delay: 300.ms,
                    curve: Curves.easeOut,
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/maxnobg2-1.png',
                  fit: BoxFit.contain,
                ).animate().fade(
                  duration: 400.ms,
                  delay: 200.ms,
                ).moveX(
                  begin: 100,
                  end: 0,
                  duration: 500.ms,
                  delay: 200.ms,
                  curve: Curves.easeOut,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Builds the video section
  Widget _buildVideoSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: FlutterFlowYoutubePlayer(
        url: 'https://youtu.be/pyFVlz9NVJs',
        autoPlay: false,
        looping: true,
        mute: false,
        showControls: true,
        showFullScreen: true,
        strictRelatedVideos: true,
      ).animate().fade(duration: 600.ms).moveX(
          begin: -100,
          end: 0,
          curve: Curves.easeOut,
          duration: 600.ms,
        ),
    );
  }

  /// Builds the benefits section
  Widget _buildBenefitsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(
            'Benefits Of Joining GetBiz.Credit',
            style: GoogleFonts.readexPro(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          Align(
            alignment: const AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: const EdgeInsets.all(0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/images/GBC-Bundle-Package-1.jpg',
                        width: MediaQuery.of(context).size.width * 0.9,
                        height: MediaQuery.of(context).size.height * 0.30,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 2),
          _buildBenefitItem('Interactive dashboard with visual phase tracking'),
          _buildBenefitItem('Curated vendor relationships for every credit tier'),
          _buildBenefitItem('Access to unsecured credit cards & business loans'),
          _buildBenefitItem('Weekly support calls (VIP Premium Members Only)'),
          _buildBenefitItem('Downloadable e-books, workbooks, and audio courses'),
          _buildBenefitItem('Mobile app to stay accountable and track credit growth'),
          _buildBenefitItem('Affiliate program to earn while you build'),
          _buildBenefitItem('Certificate of Completion when you finish all 7 phases'),
        ],
      ),
    );
  }
  
  /// Builds a single benefit item with bullet point
  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the funding section with credit card image
  Widget _buildFundingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 30),
        Text(
          'What\'s Possible When You Have the Right Funding',
          style: GoogleFonts.readexPro(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 20),
        Image.asset(
          'assets/images/CC.png',
          width: double.infinity,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCreditBenefitItemUnified('Walking into a dealership and getting approved in your business name'),
              _buildCreditBenefitItemUnified('Ordering inventory with vendor credit'),
              _buildCreditBenefitItemUnified('Finally separating your personal and business finances'),
            ],
          ),
        ),
      ],
    );
  }
  
  /// Builds a credit benefit item for the unified box with a black check mark
  Widget _buildCreditBenefitItemUnified(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check, color: Colors.black, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the "As Seen On" media section
  Widget _buildAsSeenOnSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 30),
        const Text(
          'AS SEEN ON',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        // First row: one logo centered
        Center(
          child: Image.asset('assets/images/asseen1.png', height: 110),
        ),
        const SizedBox(height: 28),
        // Second row: two logos side by side
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/asseen2.png', height: 90),
            const SizedBox(width: 40),
            Image.asset('assets/images/asseen3.png', height: 90),
          ],
        ),
        const SizedBox(height: 28),
        // Third row: two logos side by side
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/asseen4.png', height: 90),
            const SizedBox(width: 40),
            Image.asset('assets/images/asseen5.png', height: 90),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          'AND OVER 200 NEWS SITES',
          textAlign: TextAlign.center,
          style: GoogleFonts.readexPro(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.circle, color: Colors.white, size: 12),
            SizedBox(width: 8),
            Text(
              'Verified by AnotherZero.com',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Builds the target audience section
  Widget _buildTargetAudienceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 30),
        Text(
          'Who This Is For & What You\'ll Gain',
          style: GoogleFonts.readexPro(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 20),
        Image.asset(
          'assets/images/amecreho013.png',
          width: 400,
          height: 400,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 20),
        Text(
          'If you are a:',
          style: GoogleFonts.readexPro(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
        ),
        _buildNumberedItem('1', 'Startup owner looking to launch the right way'),
        _buildNumberedItem('2', 'Service provider struggling with cash flow'),
        const SizedBox(height: 20),
        Text(
          'This system is for YOU. We give you the blueprint to:',
          style: GoogleFonts.readexPro(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
        ),
        _buildNumberedItem('1', 'Establish real business credit.'),
        _buildNumberedItem('2', 'Get approved without personal guarantees.'),
        _buildNumberedItem('3', 'Set your business up to receive the capital it needs.'),
      ],
    );
  }
  
  /// Builds a numbered item for lists
  Widget _buildNumberedItem(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: AppColors.primaryBlue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the call to action section
  Widget _buildCallToActionSection() {
    final viewModel = ref.read(homeViewModelProvider.notifier);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 30),
        Text(
          'Ready To Take The First Step?',
          style: GoogleFonts.readexPro(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 20),
        Image.asset(
          'assets/images/GBC-CTA-Girl-in-yellow.png',
          width: 350,
          height: 350,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 20),
        AppButton(
          text: 'Watch Our 5-Minute Webinar',
          icon: const Icon(Icons.play_circle_outline, color: Colors.white),
          iconPosition: IconPosition.left,
          onPressed: () => viewModel.watchWebinar(context: context),
          width: double.infinity,
        ),
        const SizedBox(height: 15),
        AppButton(
          text: 'Become a Member',
          icon: const Icon(Icons.card_membership, color: Colors.white),
          iconPosition: IconPosition.left,
          onPressed: () => viewModel.navigateToMembership(context),
          width: double.infinity,
        ),
        const SizedBox(height: 15),
        AppButton(
          text: 'give us a call (877) 777-0671',
          icon: const Icon(Icons.phone, color: Colors.white),
          iconPosition: IconPosition.left,
          onPressed: () => viewModel.callSupport('(877) 777-0671'),
          width: double.infinity,
        ),
        const SizedBox(height: 30),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1A3E6F),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discover the Simple Steps to Establish & Grow Your Business Credit',
                style: GoogleFonts.readexPro(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Click below to get started now!',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: CtaButtonWidget(
                      buttonText: 'Get Started',
                      onPressed: () => viewModel.getStarted(context: context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CtaButtonWidget(
                      buttonText: 'Watch Our Webinar',
                      onPressed: () => viewModel.watchWebinar(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
