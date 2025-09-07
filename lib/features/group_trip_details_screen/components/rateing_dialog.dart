import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/group_trip_details_screen/controller/group_trip_detailes_bloc.dart';

class RatingDialog extends StatefulWidget {
 final GroupTripDetailesBloc bloc;
  final int siteId;

   RatingDialog({super.key, required this.siteId,required this.bloc});

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  int _rating = 3;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("قيّم الرحلة"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("اختر تقييمك من 1 إلى 5"),
          const SizedBox(height: 10),
          RatingBar.builder(

            initialRating: _rating.toDouble(),
            minRating: 1,
            maxRating: 5,
            allowHalfRating: true,
            direction: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, _) => const Icon(Icons.star, color: mainColor),
            onRatingUpdate: (rating) {
              setState(() => _rating = rating.toInt());
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("إلغاء"),
        ),
        ElevatedButton(
          onPressed: () {

                widget.bloc.add(SendRatingEvent(siteId: widget.siteId, rating: _rating));
            Navigator.pop(context);
          },
          child: const Text("إرسال"),
        ),
      ],
    );
  }
}
