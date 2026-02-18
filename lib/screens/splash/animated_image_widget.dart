import 'package:flutter/cupertino.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnimatedImageWidget extends StatelessWidget {
  final Duration playDuration;
  final String imageUrl;
  const AnimatedImageWidget({
    super.key,
    required this.playDuration,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        constraints: const BoxConstraints(maxHeight: 150, maxWidth: 150),
        child: Image.asset(
          imageUrl,
          fit: BoxFit.contain,
          alignment: Alignment.center,
        ))
        .animate(delay: 400.ms)
        .shimmer(duration: playDuration - 200.ms,
    color: CupertinoColors.systemYellow)
        .flip();
  }
}
