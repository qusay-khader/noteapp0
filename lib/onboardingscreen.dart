import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:notesapp/home.dart';
import 'package:notesapp/utils/size_config.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 4;

  List<Map<String, String>> slidesData = [];
  bool isLoading = true;

  final List<Gradient> _gradients = [
    LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [
        Color(0xFF1A1D3A),
        Color(0xFF2A2F52),
        Color(0xFF444A78),
        Color(0xFF6F75A2),
        Color(0xFF9295C6),
      ],
    ),
    LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [
        Color(0xFF0B152C),
        Color(0xFF1B2C44),
        Color(0xFF2F4D6A),
        Color(0xFF3C6489),
        Color(0xFF48759E),
      ],
    ),
    LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [
        Color(0xFF2A0912),
        Color(0xFF4B1324),
        Color(0xFF702035),
        Color(0xFF943247),
        Color(0xFFA23A58),
      ],
    ),
    LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: [
        Color(0xFF261306),
        Color(0xFF4A2A0D),
        Color(0xFF714C1E),
        Color(0xFF957232),
        Color(0xFF9F7C3B),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadSlides();
  }

  Future<void> _loadSlides() async {
    final String jsonString = await rootBundle.loadString(
      'assets/translation/en.json',
    );
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    final List slidesList = jsonMap['Slides'];

    setState(() {
      slidesData = slidesList.map<Map<String, String>>((item) {
        return {
          'title': item['title'] as String,
          'subtitle': item['subtitle'] as String,
        };
      }).toList();
      isLoading = false;
    });
  }

  void _goToNextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const home()),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const home()),
              );
            },
            child: Text(
              'Skip',
              style: TextStyle(
                color: Colors.white,
                fontSize: SizeConfig.textSize(16),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: SizeConfig.widthPercentage(0.01)),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(gradient: _gradients[_currentPage]),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: SizeConfig.heightPercentage(0.2)),
              SizedBox(
                width: SizeConfig.widthPercentage(1),
                height: SizeConfig.heightPercentage(0.4),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _totalPages,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Center(
                      child: Image.asset(
                        'assets/images/splashscreen/splashscreen$index.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: SizeConfig.heightPercentage(0.01)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  slidesData[_currentPage]['title']!.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: SizeConfig.textSize(24),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.heightPercentage(0.01)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  slidesData[_currentPage]['subtitle']!.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[300],
                    fontSize: SizeConfig.textSize(11),
                  ),
                ),
              ),
              SizedBox(height: SizeConfig.heightPercentage(0.15)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.widthPercentage(0.05),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _totalPages,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(
                              horizontal: SizeConfig.widthPercentage(0.008),
                            ),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: _currentPage == index
                                  ? Colors.white
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(
                      width: SizeConfig.widthPercentage(0.3),
                      height: SizeConfig.heightPercentage(0.06),
                      child: ElevatedButton(
                        onPressed: _goToNextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            49,
                            41,
                            39,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          'Next',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
