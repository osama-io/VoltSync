import 'package:flutter/cupertino.dart';

class CoupleAvatars extends StatelessWidget {
  const CoupleAvatars({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 0, 0, 16),
      width: 71,
      height: 45,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Align(
              child: SizedBox(
                width: 45,
                height: 45,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(22.5),
                    border: Border.all(
                        color: const Color(0xffffffff)),
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        'assets/img_1.png',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            // ellipse44xnA (269:2302)
            left: 26,
            top: 0,
            child: Align(
              child: SizedBox(
                width: 45,
                height: 45,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(22.5),
                    border: Border.all(
                        color: const Color(0xffffffff)),
                    image: const DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        'assets/img.png',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}