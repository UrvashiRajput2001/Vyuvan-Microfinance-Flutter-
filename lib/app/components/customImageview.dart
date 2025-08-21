/*
import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {
  final String imageUrl;
  final double size;
  final ImageShape shape;
  final Color borderColor;
  final double borderWidth;

  const CustomImage({
    Key? key,
    required this.imageUrl,
    this.size = 100.0,
    this.shape = ImageShape.square,
    this.borderColor = Colors.transparent,
    this.borderWidth = 0.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: shape == ImageShape.circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: shape == ImageShape.roundedSquare
            ? BorderRadius.circular(size * 0.15)
            : null,
        border: Border.all(color: borderColor, width: borderWidth),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

enum ImageShape {
  square,
  roundedSquare,
  circle,
}
*/


import 'package:flutter/material.dart';

enum ImageShape {
  square,
  roundedSquare,
  circle,
}

class CustomImage extends StatelessWidget {
  final String imagePath;       // Path or URL of the image
  final bool isAssetImage;      // true if the image is from assets, false if from network
  final double size;            // Size of the image (width and height)
  final ImageShape shape;       // Shape of the image (square, rounded, circle)
  final Color borderColor;      // Border color
  final double borderWidth;     // Border width

  const CustomImage({
    Key? key,
    required this.imagePath,
    this.isAssetImage = false,
    this.size = 100.0,
    this.shape = ImageShape.square,
    this.borderColor = Colors.transparent,
    this.borderWidth = 0.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: shape == ImageShape.circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: shape == ImageShape.roundedSquare
            ? BorderRadius.circular(size * 0.15)
            : null,
        border: Border.all(color: borderColor, width: borderWidth),
        image: DecorationImage(
          image: isAssetImage
              ? AssetImage(imagePath)
              : NetworkImage(imagePath) as ImageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
