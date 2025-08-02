import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:online_todo_app/components/confirm_button.dart';
import 'package:online_todo_app/pages/todo_add_page.dart';
import 'package:online_todo_app/services/auth/auth_service.dart';
import 'package:online_todo_app/services/firestore/firestore_service.dart';
import 'package:provider/provider.dart';
import 'package:timer_builder/timer_builder.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  // icons
  final logoutIcon = 'assets/todo_page/logout_icon.svg';
  final checkboxTitle = 'assets/todo_page/checkbox_title.svg';

  final String checkBoxTrue = 'assets/todo_page/check_box_true.svg';
  final String checkBoxFalse = 'assets/todo_page/check_box_false.svg';

  // instance of Auth
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // get user name
  String? getUserName() {
    return _auth.currentUser!.displayName;
  }

  // get user id
  String getUserId() {
    return _auth.currentUser!.uid;
  }

  // init user data
  @override
  void initState() {
    super.initState();
    context.read<FirestoreService>().getTodos();
  }

  // sign out user
  void signOut() {
    // get auth service
    final authService = Provider.of<AuthService>(context, listen: false);

    authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: _userName(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  // App Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TimerBuilder.periodic(
                        Duration(seconds: 1),
                        builder: (context) {
                          return Text(
                            DateFormat('yyyy년 M월 d일').format(DateTime.now()),
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.60,
                            ),
                          );
                        },
                      ),
                      GestureDetector(
                        onTap: signOut,
                        child: SvgPicture.asset(logoutIcon),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // todo list
                  Column(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            checkboxTitle,
                            width: 30,
                            height: 30,
                          ),
                          SizedBox(width: 5),
                          Text(
                            '${getUserName()} 할 일 리스트',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.50,
                            ),
                          ),
                        ],
                      ),
                      // todo list
                      StreamBuilder(
                        stream: FirebaseFirestore.instance
                            .collection('할 일 상자')
                            .doc(getUserId())
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return ListView(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: snapshot.data!.data()!.entries.map(
                                (map) {
                                  var entry = map.value.entries.first;

                                  return AnimatedOpacity(
                                    key: ValueKey(map.key),
                                    opacity: entry.value ? 0.0 : 1.0,
                                    duration: const Duration(seconds: 1),
                                    child: Padding(
                                      padding: const EdgeInsets.all(3.0),
                                      child: Container(
                                        height: 60,
                                        decoration: ShapeDecoration(
                                          color: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          shadows: const [
                                            BoxShadow(
                                              color: Color(0x26000000),
                                              blurRadius: 10,
                                              offset: Offset(0, 3),
                                              spreadRadius: 0,
                                            )
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                context
                                                    .read<FirestoreService>()
                                                    .onCompletedClick(map.key);
                                                // 1초 후 Todo삭제
                                                Future.delayed(
                                                    const Duration(seconds: 1),
                                                    () {
                                                  context
                                                      .read<FirestoreService>()
                                                      .deleteTodo(map.key);
                                                });
                                              },
                                              icon: entry.value
                                                  ? SvgPicture.asset(
                                                      checkBoxTrue)
                                                  : SvgPicture.asset(
                                                      checkBoxFalse),
                                            ),
                                            Container(
                                              width: 2,
                                              height: 28,
                                              decoration: BoxDecoration(
                                                color: const Color(0xffD9D9D9),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                            const SizedBox(width: 15),
                                            Text(
                                              entry.key,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontFamily: 'Pretendard',
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: -0.40,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ).toList(),
                            );
                          } else {
                            return Container();
                          }
                        },
                      ),
                    ],
                  )
                ],
              ),
              // go to todo add page
              ConfirmButton(
                title: '할 일 추가',
                isWhite: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TodoAddPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
