import 'package:flutter/material.dart';
import 'package:todoflutter/utils/utils.dart';
import 'package:todoflutter/widgets/common_container.dart';

class DisplayErrorMessage extends StatelessWidget {
  const DisplayErrorMessage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final deviceSize = context.deviceSize;

    return CommonContainer(
      width: deviceSize.width,
      height: deviceSize.height * 0.3,
      color: Theme.of(context).colorScheme.error,
      child: const Center(
        child: Text(
          'Something went wrong',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}