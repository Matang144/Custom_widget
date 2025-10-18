import 'package:flutter/material.dart';
import 'profile_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text(
          'โปรไฟล์ของฉัน',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal.shade400,
        foregroundColor: Colors.white,
      ),
      body: Center( // ✅ ให้อยู่กลางแนวตั้งและแนวนอน
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: const ProfileCard(
              name: 'Tairath Sornpom',
              position: 'Programmer',
              email: 'koontungfc46@gmail.com',
              phoneNumber: '0924680713',
              imageUrl:
                  'https://scontent.fbkk7-2.fna.fbcdn.net/v/t1.6435-1/51371566_1177113242462941_128312126493163520_n.jpg?stp=c0.0.599.599a_dst-jpg_s200x200_tt6&_nc_cat=102&ccb=1-7&_nc_sid=e99d92&_nc_eui2=AeHC5kcR1twlIIBn1T3CcXMqnwawzc86QiifBrDNzzpCKEgTeg5sEf03X37igoLCYlHT68QgK3FGmFPuw4na7dAv&_nc_ohc=C7EBT1J2vowQ7kNvwENQI3G&_nc_oc=Adn7VCYrW1DEMkPto3Fcy-P4JcjhPtIoW-mnRyaGoV6rzW6fghqx6sAjMenlujCvLks&_nc_zt=24&_nc_ht=scontent.fbkk7-2.fna&_nc_gid=fwns2HsYThnxPf58Lcm8aw&oh=00_AfcBjJYpGMY2_mcIzhkwugF51MkKbfqvK-XaKa9kUSEUTA&oe=691A6391',
            ),
          ),
        ),
      ),
    );
  }
}
