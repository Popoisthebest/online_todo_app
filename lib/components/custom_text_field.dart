import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String name;
  final bool isIcon;
  final String icon;
  final String hintText;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.name,
    required this.isIcon,
    required this.icon,
    required this.hintText,
    required this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TextField Name
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Text(
            name,
            style: TextStyle(
              color: Colors.black.withOpacity(0.5),
              fontSize: 14,
              fontFamily: 'Pretendard',
              fontWeight: FontWeight.w700,
              height: 1.40,
              letterSpacing: -0.35,
            ),
          ),
        ),

        SizedBox(height: 6),

        // TextField
        Container(
          padding: EdgeInsets.symmetric(horizontal: 17),
          decoration: ShapeDecoration(
            color: Color(0xFFEFEFEF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              border: InputBorder.none,
              icon: isIcon ? SvgPicture.asset(icon) : SizedBox(),
              hintText: hintText,
              hintStyle: TextStyle(
                color: Colors.black.withOpacity(0.3499999940395355),
                fontSize: 14,
                fontFamily: 'Pretendard',
                fontWeight: FontWeight.w600,
                height: 1.40,
                letterSpacing: -0.35,
              ),
            ),
          ),
        )
      ],
    );
  }
}
