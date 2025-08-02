import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:online_todo_app/components/confirm_button.dart';
import 'package:online_todo_app/components/custom_text_field.dart';
import 'package:online_todo_app/services/auth/auth_gate.dart';
import 'package:online_todo_app/services/auth/auth_service.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  // is auto login enabled
  bool isAutoLogin = false;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    // Icons
    final backIcon = 'assets/login_page/back_icon.svg';
    final emailIcon = 'assets/login_page/email_Icon.svg';
    final passwordIcon = 'assets/login_page/password_icon.svg';

    final idSaveFalse = 'assets/login_page/id_save_false.svg';
    final idSaveTrue = 'assets/login_page/id_save_true.svg';

    // TextField Controllers
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    // login user
    Future<void> login() async {
      print('login_page: 로그인 버튼 눌림');
      // get the auth service
      final authService = Provider.of<AuthService>(context, listen: false);

      try {
        await authService.signWithEmailandPassword(
            emailController.text, passwordController.text);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AuthGate(),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.toString(),
            ),
          ),
        );
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  // App Bar
                  Stack(
                    alignment: AlignmentDirectional.centerStart,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset(
                          backIcon,
                          width: 36,
                          height: 36,
                        ),
                      ),
                      Center(
                        child: Text(
                          '로그인',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: 48),

                  // TextFields
                  Column(
                    children: [
                      // Email TextField
                      CustomTextField(
                        controller: emailController,
                        name: '이메일',
                        isIcon: true,
                        icon: emailIcon,
                        hintText: '이메일을 입력해주세요.',
                        obscureText: false,
                      ),

                      SizedBox(height: 20),

                      // Password TextField
                      CustomTextField(
                        controller: passwordController,
                        name: '비밀번호',
                        isIcon: true,
                        icon: passwordIcon,
                        hintText: '비밀번호을 입력해주세요.',
                        obscureText: true,
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Save ID and Find ID/Password
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    widget.isAutoLogin = !widget.isAutoLogin;
                                  });
                                },
                                child: SvgPicture.asset(widget.isAutoLogin
                                    ? idSaveTrue
                                    : idSaveFalse)),
                            SizedBox(width: 3),
                            Text(
                              '자동 로그인',
                              style: TextStyle(
                                color: Colors.black
                                    .withOpacity(0.3499999940395355),
                                fontSize: 12,
                                fontFamily: 'Pretendard',
                                fontWeight: FontWeight.w500,
                                height: 1.40,
                                letterSpacing: -0.30,
                              ),
                            )
                          ],
                        ),
                        Text(
                          '아이디/비밀번호 찾기',
                          style: TextStyle(
                            color: Colors.black.withOpacity(0.3499999940395355),
                            fontSize: 12,
                            fontFamily: 'Pretendard',
                            fontWeight: FontWeight.w500,
                            height: 1.40,
                            letterSpacing: -0.30,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              ConfirmButton(
                title: '로그인',
                isWhite: false,
                onTap: login,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
