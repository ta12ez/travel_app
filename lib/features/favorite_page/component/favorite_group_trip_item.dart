import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/favorite_page/controller/favorite_bloc.dart';
import 'package:travel_app/features/favorite_page/model/favorite_group_trip_model.dart';
import 'package:travel_app/features/group_trip_details_screen/group_trip_details.dart';

class FavoriteGroupTripItem extends StatelessWidget {
  final FavoriteGroupTripModel groupTripModel;
  final FavoriteBloc bloc;
  const FavoriteGroupTripItem({
    super.key,
    required this.groupTripModel,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GroupTripDetails(id: groupTripModel.id!),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.hardEdge,
        child: Container(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: screenHeight(context) * 0.2,

                child: Stack(
                  children: [
                    Image.network(
                      groupTripModel.imageUrl ?? '',
                      height: screenHeight(context) * 0.2,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    if (groupTripModel.discountPercentage != null &&
                        groupTripModel.discountPercentage != 0)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(50),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                              children: [
                                Text(
                                  "عرض",
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: whitColor),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "${groupTripModel.discountPercentage}%",
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: whitColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: IconButton(
                        constraints: BoxConstraints(),
                        padding: EdgeInsets.zero,
                        icon: CircleAvatar(
                          backgroundColor: whitColor,
                          radius: 20,
                          child: Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                        onPressed: () {
                          bloc.add(
                            FavoriteGroupTripEvent(id: groupTripModel.id!),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: screenHeight(context) * 0.02,
                  horizontal: screenWidth(context) * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${groupTripModel.destinationName}',
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(color: mainColor),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${groupTripModel.details}',
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        //const Icon(Icons.star, color: Colors.amber, size: 20),
                        // const SizedBox(width: 5),
                        // Text("${groupTripModel.averageRating}",  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: mainColor),),
                        //  const Spacer(),
                        if (groupTripModel.discountPercentage != null &&
                            groupTripModel.discountPercentage != 0)
                          Text(
                            "\$${groupTripModel.finalPrice}",
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(color: mainColor),
                          ),
                        const SizedBox(width: 5),

                        Text(
                          "\$${groupTripModel.cost}",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(
                            color:
                                groupTripModel.discountPercentage != null &&
                                        groupTripModel.discountPercentage != 0
                                    ? Colors.grey
                                    : mainColor,
                            decoration:
                                groupTripModel.discountPercentage != null &&
                                        groupTripModel.discountPercentage != 0
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    ;
  }
}
