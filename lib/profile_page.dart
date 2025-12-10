import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  String name = 'Ademi Ademi';
  String bio = 'Junior Flutter Developer';
  String age = '15';
  String city = 'Бишкек';
  String interests =
      '• Мобильная разработка\n• Дизайн интерфейсов\n• Flutter\n• Игры и творчество';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 220, 230, 255),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text(
          'Профиль',
          style: GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Фото
            CircleAvatar(
              radius: 80,
              backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDCsqRYLAFDdL4Ix_AHai7kNVyoPV9Ssv1xg&s'),
            ),

            const SizedBox(height: 16),

            // Имя
            Text(
              name,
              style: GoogleFonts.montserrat(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            // Возраст
            Text(
              "Возраст: $age",
              style: GoogleFonts.roboto(fontSize: 20, color: Colors.blueGrey),
            ),

            // Город
            Text(
              "Город: $city",
              style: GoogleFonts.openSans(
                fontSize: 20,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 20),

            // Заголовок «Интересы»
            Text(
              "Интересы:",
              style: GoogleFonts.montserrat(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 10),

            // Список интересов
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                interests,
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Кнопки иконок
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, size: 30, color: Colors.indigo),
                SizedBox(width: 16),
                Icon(Icons.alternate_email, size: 30, color: Colors.deepPurple),
                SizedBox(width: 16),
                Icon(Icons.videocam, size: 30, color: Colors.blueGrey),
              ],
            ),

            const SizedBox(height: 20),

            // Кнопка Follow
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Follow',
                style: GoogleFonts.montserrat(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// 