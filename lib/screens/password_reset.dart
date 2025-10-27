import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:staff_app_new/providers/auth_provider.dart';
import 'package:staff_app_new/screens/password_reset_sent_page.dart';
import 'package:staff_app_new/widgets/primary_button.dart';

class PasswordResetPage extends StatelessWidget {
  const PasswordResetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final provider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'パスワード再設定',
          style: TextStyle(
            fontFamily: 'Hiragino Sans',
            fontWeight: FontWeight.w400,
            fontSize: 15,
            color: Color(0xff001434),
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '現在使っているメールアドレスを入力してください。パスワード再設定用のメールをお送りします。',
              style: TextStyle(
                fontFamily: 'Hiragino Sans',
                fontWeight: FontWeight.w400,
                fontSize: 14.8,
                color: Color(0xff5D5F62),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'メールアドレス',
              style: TextStyle(
                fontFamily: 'Hiragino Sans',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Color(0xff5D5F62),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              onChanged: provider.updateResetEmail,
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                hintText: '',
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: const BorderSide(color: Color(0xff002F7B)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide:
                      const BorderSide(color: Color(0xff002F7B), width: 1.2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Consumer<AuthProvider>(
              builder: (context, p, _) => PrimaryButton(
                label: 'パスワード再設定用メールを送信',
                onPressed: () async {
                  p.isValidEmail
                      ? await provider.resetPassword(emailController.text)
                      : null;
                  p.isValidEmail
                      ? Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PasswordResetSentPage(
                              email: emailController.text,
                            ),
                          ))
                      : null;
                },
                enabled: p.isValidEmail,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
