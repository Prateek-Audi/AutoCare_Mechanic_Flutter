
import 'package:flutter/material.dart';

import '../../widgets/annoted_scaffold.dart';
import 'widgets/onboarding_body_widget.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnnotatedScaffold(child: OnBoardingBodyWidget());
  }
}
