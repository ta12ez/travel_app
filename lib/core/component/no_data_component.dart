import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/screen_size.dart';

import '../constant/color.dart';

class NoDataComponent extends StatelessWidget {
  const NoDataComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight(context) * 0.36,
      width: double.infinity,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.error_outline, size: 40, color: mainColor),
            Text(
              "No data",
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: mainColor),
            ),
          ],
        ),
      ),
    );
  }
}
