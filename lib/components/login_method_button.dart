import 'package:flutter/material.dart';

class LoginMethodButton extends StatelessWidget {
  final String text;
  final String iconImage;
  final Function()? onTap;

  const LoginMethodButton({
    super.key,
    required this.text,
    required this.iconImage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: ShapeDecoration(
          color: Color(0xFFF5F5F5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Stack(
          alignment: AlignmentDirectional.centerStart,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Image.asset(
                iconImage,
                width: 24,
                height: 24,
              ),
            ),
            Center(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
