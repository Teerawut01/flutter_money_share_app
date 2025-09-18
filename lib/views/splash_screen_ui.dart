import 'package:flutter/material.dart';
import 'package:flutter_money_share_app/views/input_money_share_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    // โค้ดหน่วงหน้าจอ
    Future.delayed(
        Duration(
          seconds: 3,
        ), () {
      // สิ่งที่ทำเมื่อครบเวลาหน่วง
      // เปิดหน้าจอ InputMoneyShareUi() แบบย้อนกลับไม่ได้
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => InputMoneyShareUi(),
        ),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 25, 9, 109),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 250,
              fit: BoxFit.contain,
            ),
            Text(
              'แชร์เงินกันเถอะ',
              style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            SizedBox(
              height: 20,
            ),
            CircularProgressIndicator(
              color: const Color.fromARGB(255, 181, 179, 54),
            ),
          ],
        ),
      ),
    );
  }
}
