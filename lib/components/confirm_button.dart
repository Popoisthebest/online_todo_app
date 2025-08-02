import 'package:flutter/material.dart';

class ConfirmButton extends StatelessWidget {
  final String title;
  final bool isWhite;
  final Function()? onTap;

  const ConfirmButton({
    super.key,
    required this.title,
    required this.isWhite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: isWhite ? Colors.white : Colors.black,
          border: Border.all(
            color: Colors.black,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isWhite ? Colors.black : Colors.white,
              fontSize: 18,
              fontFamily: 'Pretendard',
              fontWeight: FontWeight.w700,
              letterSpacing: -0.45,
            ),
          ),
        ),
      ),
    );
  }
}
