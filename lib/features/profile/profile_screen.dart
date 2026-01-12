import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black87),
        title: Text(
          "Profil & Ayarlar",
          style: GoogleFonts.poppins(color: Colors.black87, fontSize: 18.sp),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          children: [
            // Kullanıcı Avatarı (Dummy)
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
            SizedBox(height: 10.h),
            Text(
              "Misafir Kullanıcı",
              style: GoogleFonts.poppins(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "ID: 8493021",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            
            SizedBox(height: 30.h),

            // Premium Kartı
            GestureDetector(
              onTap: () => context.push('/paywall'),
              child: Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 30),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Premium'a Geç",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          "Reklamları kaldır, sınırsız konuş",
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12.sp),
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

            // Ayarlar Listesi
            _buildSettingsTile(Icons.restore, "Satın Alımı Geri Yükle"),
            _buildSettingsTile(Icons.language, "Dil Seçenekleri"),
            _buildSettingsTile(Icons.privacy_tip_outlined, "Gizlilik Sözleşmesi"),
            _buildSettingsTile(Icons.description_outlined, "Kullanım Şartları"),
            _buildSettingsTile(Icons.mail_outline, "Bize Ulaşın"),
            
            SizedBox(height: 20.h),
            
            // Çıkış Yap (Sadece görsel)
            TextButton(
              onPressed: () {},
              child: Text(
                "Çıkış Yap v1.0.0",
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title, style: GoogleFonts.poppins(fontSize: 14.sp)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {}, // Boş fonksiyon
      ),
    );
  }
}