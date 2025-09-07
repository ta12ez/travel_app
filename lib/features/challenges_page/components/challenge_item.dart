import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/challenges_page/controller/challenge_bloc.dart';
import 'package:travel_app/features/challenges_page/model/challenge_model.dart';

class ChallengeItem extends StatelessWidget {
  final ChallengeModel challenge;
  final int index;

  const ChallengeItem({super.key, required this.challenge, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: () {
          context.read<ChallengeBloc>().add(ToggleChallengeExpandEvent(index));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image.asset(
            //   challenge.image,
            //   height: screenHeight(context)*0.2,
            //   width: double.infinity,
            //   fit: BoxFit.cover,
            // ),
            Padding(
              padding:  EdgeInsets.symmetric(vertical:  screenHeight(context)*0.02,horizontal: screenWidth(context)*0.02),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [

                      Expanded(
                        child: Text(
                          challenge.name,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
                        ),
                      ),
                      Icon(
                        challenge.isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: mainColor,
                      ),
                    ],
                  ),
                  if (challenge.isExpanded) ...[
                    const SizedBox(height: 8),
                    Text(
                      challenge.condition,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
