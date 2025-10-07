
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgAssets extends StatelessWidget {
  final double ?height;
  final double? width;
  final String path;
  final BoxFit ?fit;
  final ColorFilter ?colorFilter;

  const SvgAssets({super.key,
      this.height,
      this.fit,
      this.width,
    this.colorFilter,
    required this.path
  });

  @override
  Widget build(BuildContext context) {
    return  SvgPicture.asset(
        path,
      height: height,
      width: width,
      fit: fit ?? BoxFit.contain,
      colorFilter: colorFilter,

    );
  }
}
