import 'package:flutter/material.dart';
import 'package:staff_app_new/screens/home_screen.dart';
import 'package:staff_app_new/widgets/primary_button.dart';

class PasswordResetSentPage extends StatelessWidget {
  final String email;

  const PasswordResetSentPage({super.key, required this.email});

  String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    final name = parts[0];
    final maskedName = name.length > 2
        ? '${name[0]}${'*' * (name.length - 2)}${name[name.length - 1]}'
        : '${name[0]}*';
    return '$maskedName@${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final maskedEmail = maskEmail(email);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'パスワード再設定',
          style: TextStyle(
              color: Color(0xff001434),
              fontSize: 15,
              fontFamily: 'Hiragino Sans',
              fontWeight: FontWeight.w400),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'メールを送信しました',
              style: TextStyle(
                fontFamily: 'Hiragino Sans',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xff001434),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$maskedEmail 宛にパスワード再設定用のメールをお送りしました。メールに記載されたURLをクリックしてください。',
              style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xff5D5F62),
                  fontFamily: 'Hiragino Sans'),
            ),
            SizedBox(
              height: 52,
            ),
            PrimaryButton(
                label: 'ログイン画面に戻る',
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(),
                      ));
                },
                enabled: true)
          ],
        ),
      ),
    );
  }
}
