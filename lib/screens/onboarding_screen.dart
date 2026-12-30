import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/ghee_jar.dart';
import '../widgets/primary_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const LoginScreen()));
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const BrandMark(size: 44),
                  const Spacer(),
                  TextButton(
                    onPressed: () => _openLogin(context),
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: MithilaColors.muted),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (page) {
                    setState(() => _currentPage = page);
                  },
                  children: const [
                    _OnboardingPage(
                      visual: _BrandVisual(),
                      title: 'A little tradition.\nEvery day.',
                      description: 'Bring the warmth of Mithila to your table with pure, golden ghee made with care.',
                    ),
                    _OnboardingPage(
                      visual: _JarVisual(),
                      title: 'Pure ghee.\nNothing else.',
                      description: 'Made in small batches using traditional methods and carefully sourced ingredients.',
                    ),
                    _OnboardingPage(
                      visual: _DeliveryVisual(),
                      title: 'From Mithila\nto your table.',
                      description: 'Fresh, nourishing ghee delivered straight to your home, wherever you are.',
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: _currentPage == index ? 24 : 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? MithilaColors.green
                          : MithilaColors.line,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                label: _currentPage == 2 ? 'Get started' : 'Next',
                icon: _currentPage == 2
                    ? Icons.arrow_forward
                    : Icons.arrow_forward,
                onPressed: () {
                  if (_currentPage == 2) {
                    _openLogin(context);
                  } else {
                    _nextPage();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.visual,
    required this.title,
    required this.description,
  });

  final Widget visual;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        visual,
        const SizedBox(height: 34),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: MithilaColors.green,
            fontFamily: 'Lora',
            fontSize: 29,
            height: 1.15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: MithilaColors.muted,
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _BrandVisual extends StatelessWidget {
  const _BrandVisual();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 224,
        height: 224,
        decoration: const BoxDecoration(
          color: MithilaColors.cream,
          shape: BoxShape.circle,
        ),
        child: const Center(child: BrandMark(size: 156)),
      ),
    );
  }
}

class _JarVisual extends StatelessWidget {
  const _JarVisual();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 224,
        height: 224,
        decoration: const BoxDecoration(
          color: MithilaColors.paleGreen,
          shape: BoxShape.circle,
        ),
        child: const Center(child: GheeJar(height: 170)),
      ),
    );
  }
}

class _DeliveryVisual extends StatelessWidget {
  const _DeliveryVisual();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 224,
        height: 224,
        decoration: const BoxDecoration(
          color: MithilaColors.cream,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.local_shipping_outlined,
          size: 112,
          color: MithilaColors.green,
        ),
      ),
    );
  }
}
