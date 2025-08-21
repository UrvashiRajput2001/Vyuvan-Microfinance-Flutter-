// import 'package:flutter/material.dart';
//
// class CustomTextBox extends StatelessWidget {
//   final String text;
//   final double borderRadius;
//   final Color borderColor;
//   final Color backgroundColor;
//   final TextStyle? textStyle;
//   final EdgeInsets padding;
//   final EdgeInsets margin;
//   final Alignment alignment;
//
//   const CustomTextBox({
//     Key? key,
//     required this.text,
//     this.borderRadius = 12.0,
//     this.borderColor = Colors.grey,
//     this.backgroundColor = Colors.white,
//     this.textStyle,
//     this.padding = const EdgeInsets.all(12.0),
//     this.margin = EdgeInsets.zero,
//     this.alignment = Alignment.centerLeft,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // return Container(
//     //   decoration: BoxDecoration(
//     //     color: backgroundColor,
//     //     borderRadius: BorderRadius.circular(borderRadius),
//     //     border: Border.all(color: borderColor),
//     //   ),
//     //   padding: padding,
//     return Text(
//         text,
//         style: textStyle ??
//             const TextStyle(
//               fontSize: 16.0,
//               color: Colors.black,
//             ),
//       );
//     // );
//   }
// }


import 'package:flutter/material.dart';

class CustomTextBox extends StatelessWidget {
  final String text;
  final double borderRadius;
  final Color borderColor;
  final Color backgroundColor;
  final TextStyle? textStyle;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final TextAlign textAlign;

  const CustomTextBox({
    Key? key,
    required this.text,
    this.borderRadius = 0.0,
    this.borderColor = Colors.grey,
    this.backgroundColor = Colors.white,
    this.textStyle,
    this.padding = const EdgeInsets.all(0.0),
    this.margin = EdgeInsets.zero,
    this.textAlign = TextAlign.left,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      // child: DecoratedBox(
      //   decoration: BoxDecoration(
      //     color: backgroundColor,
      //     borderRadius: BorderRadius.circular(borderRadius),
      //     border: Border.all(color: borderColor),
      //   ),
        child: Padding(
          padding: padding,
          child: Text(
            text,
            textAlign: textAlign,
            style: textStyle ??
                const TextStyle(
                  fontSize: 16.0,
                  color: Colors.black,
                ),
          ),
        // ),
      ),
    );
  }
}
