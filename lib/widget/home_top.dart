//import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:plant_shop1/constants/constants.dart';
//import 'package:shimmer/shimmer.dart';

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 30,
        left: screenContentPadding,
        right: screenContentPadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_title(), _userAvatar()],
      ),
    );
  }

  Widget _title() {
    return Expanded(
      child: Text(
        'Hello, Anuja',
        style: TextStyle(
          fontSize: 26,
          height: 1.3,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _userAvatar() {
    final double size = 54;
    final double borderRadius = size;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 245, 245, 245),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Center(
        child: Image.asset(
          'assets/pictures/plants/d1.jpg',
          width: size,
          height: size,
          /* decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
         ),*/
        ),
      ),
      /*placeholder: (context, url) => Shimmer.fromColors(
            baseColor: Colors.grey[200]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          ),
        ),
      ),*/
    );
  }
}
