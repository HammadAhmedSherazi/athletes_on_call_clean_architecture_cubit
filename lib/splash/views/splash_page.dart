part of 'views.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  bool _showButton = false;
  late final AnimationController _lottieController;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // Delay for a smoother effect if desired
        Future.delayed(const Duration(milliseconds: 200), () {
          setState(() {
            _showButton = true;
          });
        });
      }
    });
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Lottie.asset(
            'assets/lottie/splash.json',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            repeat: false,
            animate: true,
            frameRate: FrameRate.max,
            controller: _lottieController,
            onLoaded: (composition) {
              // Set a minimum duration for smoothness
              final minDuration = Duration(milliseconds: 2500);
              final compDuration = composition.duration;
              _lottieController.duration =
                  compDuration > minDuration ? compDuration : minDuration;
              _lottieController.forward();
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedSlide(
              offset: _showButton ? Offset(0, 0) : Offset(0, 1),
              duration: Duration(milliseconds: 1000), // slower animation
              curve: Curves.easeOutCubic,
              child:
                  _showButton
                      ? Padding(
                        padding:  EdgeInsets.only(
                          bottom: AppTheme.bottomPadding,
                          left: AppTheme.horizontalPadding,
                          right: AppTheme.horizontalPadding,
                        ),
                        child: CustomElevatedButton(
                          width: double.infinity,
                          onTap: () {
                            context.pushPage(SelectRoleView());
                          },
                          title: 'Get Started',
                        ),
                      )
                      : SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
