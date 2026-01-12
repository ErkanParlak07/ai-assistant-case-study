import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Hafif gri arka plan
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.smart_toy, color: Colors.white),
            ),
            SizedBox(width: 10.w),
            Text(
              "AI Asistan",
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/profile'), // Profil sayfasına git
            icon: const Icon(Icons.person_outline, color: Colors.black87),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            
            // 1. Karşılama Metni
            Text(
              "Merhaba, \nBugün ne üretelim?",
              style: GoogleFonts.poppins(
                fontSize: 26.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            
            SizedBox(height: 20.h),

            // 2. Premium Banner (Satış Stratejisi)
            GestureDetector(
              onTap: () => context.push('/paywall'),
              child: Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blueAccent, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.diamond, color: Colors.white, size: 30),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pro'ya Yükselt",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          "Sınırsız mesaj ve GPT-4 erişimi",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),

            SizedBox(height: 25.h),
            
            Text(
              "Önerilenler",
              style: GoogleFonts.poppins(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 15.h),

            // 3. Özellik Kutucukları (Grid Yapısı)
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // Yan yana 2 kutu
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 15.h,
                childAspectRatio: 1.1, // Kutuların kareye yakın olması için
                children: [
                  _buildFeatureCard(
                    context,
                    title: "Sohbet Et",
                    icon: Icons.chat_bubble_outline,
                    color: Colors.orange,
                    route: '/chat', // Bu sayfayı birazdan yapacağız
                  ),
                  _buildFeatureCard(
                    context,
                    title: "Kod Yaz",
                    icon: Icons.code,
                    color: Colors.blue,
                    route: '/chat',
                  ),
                  _buildFeatureCard(
                    context,
                    title: "Çeviri",
                    icon: Icons.translate,
                    color: Colors.green,
                    route: '/chat',
                  ),
                  _buildFeatureCard(
                    context,
                    title: "E-posta",
                    icon: Icons.mail_outline,
                    color: Colors.purple,
                    route: '/chat',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Yeni Sohbet Başlat Butonu (FAB)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/chat'),
        backgroundColor: Colors.black,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text("Yeni Sohbet", style: GoogleFonts.poppins(color: Colors.white)),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, {required String title, required IconData icon, required Color color, required String route}) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28.sp),
            ),
            SizedBox(height: 15.h),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}