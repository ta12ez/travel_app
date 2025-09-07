import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/group_trip_details_screen/controller/group_trip_detailes_bloc.dart';
import 'package:travel_app/features/group_trip_details_screen/model/group_trip_detailes.dart';

class AttachmentCard extends StatelessWidget {
  final Attachment attachmentModel;

  const AttachmentCard({super.key, required this.attachmentModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GroupTripDetailesBloc, GroupTripDetailesState>(
      builder: (context, state) {
        final bloc = BlocProvider.of<GroupTripDetailesBloc>(context);
        final isSelected = attachmentModel.selectedCount > 0;

        return Card(
          color: isSelected
              ? mainColor.withOpacity(0.1)
              : Theme.of(context).cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSelected
                ? BorderSide(color: mainColor, width: 1.5)
                : BorderSide.none,
          ),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                // مساحة لصورة لو كانت موجودة لاحقًا
                SizedBox(width: screenWidth(context) * 0.02),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${attachmentModel.name}",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${attachmentModel.price} \$",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      color: mainColor,
                      onPressed: () {
                        if (attachmentModel.selectedCount > 0) {
                          bloc.add(DecreaseAttachmentEvent(id: attachmentModel.id!));
                        }
                      },
                    ),
                    Text(
                      "${attachmentModel.selectedCount}",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      color: mainColor,
                      onPressed: () {
                        bloc.add(IncreaseAttachmentEvent(id: attachmentModel.id!));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
