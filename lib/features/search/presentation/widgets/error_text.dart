import 'package:flutter/material.dart';

import '../../../../core/domain/usecases/failures.dart';

class ErrorText extends StatelessWidget {
  final Failure failure;
  const ErrorText({super.key, required this.failure});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Error: ${failure.message}',
      style: const TextStyle(color: Colors.red, fontSize: 16),
    );
  }
}
