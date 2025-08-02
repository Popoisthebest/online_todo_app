import 'package:flutter/material.dart';
import 'package:online_todo_app/components/login_method_button.dart';
import 'package:online_todo_app/pages/login_page.dart';
import 'package:online_todo_app/pages/signup_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final googleIcon = 'assets/landing_page/login_method_icons/Google_logo.png';
    final facebookIcon =
        'assets/landing_page/login_method_icons/Facebook_logo.png';
    final appleIcon = 'assets/landing_page/login_method_icons/Apple_logo.png';
    final emailIcon = 'assets/landing_page/login_method_icons/Email_logo.png';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // AppName and SubText
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Goaler',
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                      Text(
                        '체크리스트를\n모두 채우는 그날까지.',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),

                // Login Methods and Terms and Conditions
                Column(
                  spacing: 5,
                  children: [
                    // SingUp Methods
                    LoginMethodButton(
                      text: 'Goole로 계속하기',
                      iconImage: googleIcon,
                      onTap: () {},
                    ),
                    LoginMethodButton(
                        text: 'Facebook 계속하기',
                        iconImage: facebookIcon,
                        onTap: () {}),
                    LoginMethodButton(
                        text: 'Apple로 계속하기',
                        iconImage: appleIcon,
                        onTap: () {}),
                    LoginMethodButton(
                        text: 'Email로 계속하기',
                        iconImage: emailIcon,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        }),

                    SizedBox(height: 16),

                    // Login with Email
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 5,
                      children: [
                        Text(
                          '이미 계정이 있나요?',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            '로그인',
                            style: TextStyle(
                              color: Color(0xFF189FFF),
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.30,
                              decoration: TextDecoration.underline,
                              decorationColor: Color(0xFF189FFF),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 50),

                    // Terms and Conditions\
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '계속 진행하시면 Goaler의 ',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -0.30,
                            ),
                          ),
                          TextSpan(
                            text: '서비스 약관',
                            style: TextStyle(
                              color: Color(0xFF189FFF),
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -0.30,
                            ),
                          ),
                          TextSpan(
                            text: ' 및 ',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -0.30,
                            ),
                          ),
                          TextSpan(
                            text: '개인정보처리\n방침',
                            style: TextStyle(
                              color: Color(0xFF189EFF),
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -0.30,
                            ),
                          ),
                          TextSpan(
                            text: '에 동의하시게 됩니다.',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -0.30,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
