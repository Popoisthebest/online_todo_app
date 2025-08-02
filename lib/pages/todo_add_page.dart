import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:online_todo_app/components/confirm_button.dart';
import 'package:online_todo_app/components/custom_text_field.dart';
import 'package:online_todo_app/services/firestore/firestore_service.dart';
import 'package:provider/provider.dart';

class TodoAddPage extends StatelessWidget {
  TodoAddPage({super.key});

  // icon
  final backIcon = 'assets/login_page/back_icon.svg';

  // text controllers
  final TextEditingController _todoNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                          '할 일 추가',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      )
                    ],
                  ),

                  // todo name text field
                  CustomTextField(
                      controller: _todoNameController,
                      name: '제목',
                      isIcon: false,
                      icon: '',
                      hintText: '제목을 입력해 주세요.',
                      obscureText: false)
                ],
              ),
              ConfirmButton(
                title: '추가하기',
                isWhite: false,
                onTap: () {
                  context
                      .read<FirestoreService>()
                      .addTodo(_todoNameController.text);

                  Navigator.pop(context);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
