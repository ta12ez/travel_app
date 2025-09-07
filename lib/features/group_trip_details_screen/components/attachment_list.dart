import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/features/group_trip_details_screen/components/attachment_card.dart';
import 'package:travel_app/features/group_trip_details_screen/controller/group_trip_detailes_bloc.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';

class AttachmentList extends StatelessWidget {

  const AttachmentList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GroupTripDetailesBloc,GroupTripDetailesState >(
      builder: (context, state) {
        GroupTripDetailesBloc bloc = BlocProvider.of<GroupTripDetailesBloc>(context);
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: bloc.groupTripDetailesModel?.attachments.length??0,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            return AttachmentCard(attachmentModel:bloc.groupTripDetailesModel!.attachments[index],);
          },
        );
      },
    );;
  }
}
