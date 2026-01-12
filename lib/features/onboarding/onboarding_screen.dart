import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

// Onboarding Sayfa Verileri
  final List<Map<String, String>> _pages = [
    {
      "title": "Yapay Zeka Asistanı",
      "desc": "Sorularını sor, anında cevap al. En gelişmiş AI teknolojisi cebinde.",
      // LottieFiles Resmi Robot Animasyonu
      "lottie": "https://assets5.lottiefiles.com/packages/lf20_sk5h1kfn.json" 
    },
    {
      "title": "Yaratıcı Çözümler",
      "desc": "Kod yazdır, metin özetlet veya tavsiye al. Sınırsız olasılıklar.",
      // LottieFiles Resmi Ampul/Fikir Animasyonu
      "lottie": "https://assets9.lottiefiles.com/packages/lf20_wys2hpnw.json" 
    },
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Onboarding bitti, Paywall ekranına git
      context.go('/paywall');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Sayfa Değiştirici (PageView)
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.network(
                        _pages[index]["lottie"]!,
                        height: 300.h,
                        fit: BoxFit.contain,
                        // EĞER LİNK BOZUKSA UYGULAMA ÇÖKMESİN, BUNU GÖSTERSİN:
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.smart_toy_outlined, // Yedek ikon
                            size: 150.h,
                            color: Colors.blueAccent.withValues(alpha: 0.5),
                          );
                        },
                      ),
                      SizedBox(height: 30.h),
                      Text(
                        _pages[index]["title"]!,
                        style: GoogleFonts.poppins(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40.w),
                        child: Text(
                          _pages[index]["desc"]!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            
            // Alt Kısım (Noktalar ve Buton)
            Expanded(
              flex: 1,
              child: Column(
                children: [
                  // Sayfa Noktaları (Indicators)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        height: 10.h,
                        width: _currentPage == index ? 20.w : 10.w,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? Colors.blue : Colors.grey[300],
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Devam Butonu
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55.h,
                      child: ElevatedButton(
                        onPressed: _nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          _currentPage == 0 ? "Devam Et" : "Başla",
                          style: GoogleFonts.poppins(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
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
    );
  }
}