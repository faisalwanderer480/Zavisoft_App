import 'package:flutter/material.dart';
import '../gen/colors.gen.dart';

class WaitingWidget extends StatelessWidget {
  const WaitingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator(
      color: AppColors.c3A1222,
      strokeWidth: 2.5,
    );
  }
}
