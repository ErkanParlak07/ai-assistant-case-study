import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  // 0: Haftalık, 1: Yıllık
  int _selectedPlanIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Premium hissi için siyah arka plan
      body: Stack(
        children: [
          // Arka plan efekti (Hafif mavi gradient)
          // Arka plan efekti (Hafif mavi gradient)
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent, 
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withValues(alpha: 0.4), // Güncel kod
                    blurRadius: 100, // Hata veren kısım buraya taşındı
                    spreadRadius: 20,
                  ),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Üst Kısım: Kapat Butonu
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        // Çarpıya basınca Ana Sayfaya atar (Satın almadan geçiş)
                        context.go('/home');
                      },
                      icon: const Icon(Icons.close, color: Colors.white70),
                    ),
                  ),
                  
                  SizedBox(height: 20.h),
                  
                  // Başlık ve İkon
                  Icon(Icons.diamond_outlined, color: Colors.blueAccent, size: 60.sp),
                  SizedBox(height: 20.h),
                  Text(
                    "PRO'ya Yükselt",
                    style: GoogleFonts.poppins(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Sınırları kaldır ve yapay zekanın tam gücünü kullan.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: Colors.white70,
                    ),
                  ),

                  SizedBox(height: 30.h),

                  // Avantajlar Listesi
                  _buildFeatureItem("Sınırsız Mesajlaşma"),
                  _buildFeatureItem("Daha Hızlı Yanıtlar (GPT-4)"),
                  _buildFeatureItem("Reklamsız Deneyim"),
                  
                  const Spacer(),

                  // Paket Seçenekleri
                  Row(
                    children: [
                      _buildPlanOption(
                        index: 0,
                        title: "Haftalık",
                        price: "₺49.99",
                        subtext: "/hafta",
                      ),
                      SizedBox(width: 15.w),
                      _buildPlanOption(
                        index: 1,
                        title: "Yıllık",
                        price: "₺499.99",
                        subtext: "/yıl",
                        isBestValue: true,
                      ),
                    ],
                  ),

                  SizedBox(height: 25.h),

                  // Satın Al Butonu
                  SizedBox(
                    width: double.infinity,
                    height: 55.h,
                    child: ElevatedButton(
                      onPressed: () {
                        // Satın alma başarılı gibi davranıp Home'a atıyoruz
                        context.go('/home');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Devam Et",
                        style: GoogleFonts.poppins(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 15.h),
                  
                  // Alt Metinler (Restore, Privacy vb.)
                  Text(
                    "Restore Purchase • Terms of Use • Privacy Policy",
                    style: GoogleFonts.poppins(
                      fontSize: 10.sp,
                      color: Colors.white38,
                    ),
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Avantaj Maddesi Widget'ı
  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.blueAccent, size: 20),
          SizedBox(width: 10.w),
          Text(
            text,
            style: GoogleFonts.poppins(fontSize: 15.sp, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Paket Seçim Kartı Widget'ı
  Widget _buildPlanOption({
    required int index,
    required String title,
    required String price,
    required String subtext,
    bool isBestValue = false,
  }) {
    bool isSelected = _selectedPlanIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedPlanIndex = index;
          });
        },
        child: Container(
          padding: EdgeInsets.all(15.w),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blueAccent.withValues(alpha: 0.2) : Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: isSelected ? Colors.blueAccent : Colors.transparent,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              if (isBestValue)
                Container(
                  margin: EdgeInsets.only(bottom: 5.h),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "EN İYİ FİYAT",
                    style: GoogleFonts.poppins(fontSize: 9.sp, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.white60,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                subtext,
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}