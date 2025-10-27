import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:provider/provider.dart';
import 'package:staff_app_new/screens/password_reset.dart';

import '../providers/auth_provider.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  void _submit() async {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    if (!_form.currentState!.validate()) return;

    final ok = await auth.login(_email.text.trim(), _password.text.trim());
    print('ok value is $ok');
    if (ok) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final formValid = auth.isFormValid;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Form(
            key: _form,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 116),
              child: Column(children: [
                const Text(
                  'ログイン',
                  style: TextStyle(
                      fontFamily: 'Hiragino Sans',
                      fontSize: 23,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff001434)),
                ),
                const SizedBox(
                  height: 40,
                ),
                _textFormField(context, 'メールアドレス', _email, (v) {
                  final emailRegex =
                      RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (v == null || v.isEmpty) {
                    return 'メールアドレスを入力してください';
                  } else if (!emailRegex.hasMatch(v)) {
                    return '正しいメールアドレスを入力してください';
                  }
                  return null;
                }, false, false, true, auth),
                const SizedBox(height: 24),
                _textFormField(context, 'パスワード', _password, (v) {
                  return null;
                }, true, true, false, auth),
                const SizedBox(height: 24),
                // Align(
                //     alignment: Alignment.centerRight,
                //     child: TextButton(
                //         onPressed: () {
                //           // Navigator.push(
                //           //     context,
                //           //     MaterialPageRoute(
                //           //         builder: (_) => const ResetPasswordScreen()));
                //         },
                //         child: const Text('Forgot password?'))),

                PrimaryButton(
                    label: 'ログイン',
                    onPressed: formValid && !auth.loading ? _submit : () {},
                    loading: auth.loading,
                    enabled: formValid),
                const SizedBox(height: 48.5),
                Consumer<AuthProvider>(
                  builder: (context, auth, _) {
                    final hasError =
                        auth.error != null && auth.error!.isNotEmpty;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      height: hasError ? null : 0, // auto expand/collapse
                      constraints: BoxConstraints(
                        minHeight: hasError ? 40 : 0,
                        maxHeight: hasError ? 120 : 0,
                      ),
                      margin: EdgeInsets.only(top: hasError ? 16 : 0),
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: hasError ? 10 : 0,
                      ),
                      decoration: BoxDecoration(
                        color: hasError
                            ? const Color(0xffF7E6E6)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: hasError
                            ? Border.all(color: const Color(0xffE7B0B0))
                            : Border.all(color: Colors.transparent),
                      ),
                      child: AnimatedOpacity(
                        opacity: hasError ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 250),
                        child: hasError
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.cancel_outlined,
                                    color: Color(0xffB30000),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      auth.error!,
                                      style: const TextStyle(
                                        color: Color(0xffB30000),
                                        fontSize: 14,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink(),
                      ),
                    );
                  },
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _textFormField(
      BuildContext context,
      String text,
      TextEditingController controller,
      String? Function(String?)? validator,
      bool isResetPassReq,
      bool isTextObscure,
      bool isEmail,
      AuthProvider provider) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: const TextStyle(
                  fontFamily: 'Hiragino Sans',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff5D5F62)),
            ),
            isResetPassReq
                ? GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PasswordResetPage(),
                          ));
                    },
                    child: const Text(
                      'パスワードを忘れた',
                      style: TextStyle(
                          fontFamily: 'Hiragino Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff5D5F62)),
                    ),
                  )
                : const SizedBox(),
          ],
        ),
        const SizedBox(
          height: 4,
        ),
        TextFormField(
            onChanged: (value) {
              isEmail
                  ? provider.updateEmail(value)
                  : provider.updatePassword(value);
            },
            obscureText: isTextObscure,
            obscuringCharacter: '●',
            style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                fontFamily: 'Hiragino Sans',
                color: Color(0xff1C1C1C)),
            controller: controller,
            decoration: InputDecoration(
                border: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xffDDE2E9), width: 1),
              borderRadius: BorderRadius.circular(4),
            )),
            validator: validator),
      ],
    );
  }
}
