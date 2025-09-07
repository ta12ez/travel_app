import 'package:flutter/material.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/group_trip_page/model/groupTripModel.dart';

Future<int?> showAttachmentBottomSheet(
  BuildContext context,
  List<Attachment> attachments,
) {
  return showModalBottomSheet<int>(
    context: context,
    builder:
        (_) => Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "المرفقات:",
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: mainColor),
              ),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: attachments.length,
                  itemBuilder:
                      (_, i) => ListTile(
                        title: Text(
                          attachments[i].name ?? '',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        onTap: () => Navigator.pop(context, attachments[i].id),
                      ),
                  separatorBuilder: (BuildContext context, int index) {
                    return Container(
                      width: double.infinity,
                      height: 1,
                      color: Theme.of(context).scaffoldBackgroundColor,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
  );
}

Future<RangeValues?> showPriceBottomSheet(BuildContext context) {
  RangeValues selectedRange = const RangeValues(0, 100000);
  final TextEditingController minController = TextEditingController(
    text: selectedRange.start.round().toString(),
  );
  final TextEditingController maxController = TextEditingController(
    text: selectedRange.end.round().toString(),
  );

  return showModalBottomSheet<RangeValues>(
    context: context,
    isScrollControlled: true,
    builder:
        (_) => StatefulBuilder(
          builder:
              (c, setState) => Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "اختر نطاق السعر",
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "S.P ${selectedRange.start.round()}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          "S.P ${selectedRange.end.round()}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),

                    RangeSlider(
                      activeColor: mainColor,
                      values: selectedRange,
                      min: 0,
                      max: 100000,
                      divisions: 1000,
                      labels: RangeLabels(
                        "S.P ${selectedRange.start.round()}",
                        "S.P ${selectedRange.end.round()}",
                      ),
                      onChanged: (v) {
                        setState(() {
                          selectedRange = v;
                          minController.text = v.start.round().toString();
                          maxController.text = v.end.round().toString();
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Row(
                    //   children: [
                    //
                    //     Expanded(
                    //       child: TextFromFildeComponent(
                    //         controller: minController,
                    //         keyboardType: TextInputType.number,
                    //
                    //         onChanged: (val) {
                    //           final newMin = double.tryParse(val) ?? selectedRange.start;
                    //           if (newMin <= selectedRange.end) {
                    //             setState(() {
                    //               selectedRange = RangeValues(newMin, selectedRange.end);
                    //             });
                    //           }
                    //         },
                    //       ),
                    //     ),
                    //     const SizedBox(width: 10),
                    //     Expanded(
                    //       child: Column(
                    //         children: [
                    //           Container(
                    //             decoration: BoxDecoration(
                    //               borderRadius: BorderRadius.circular(25),
                    //               color: Theme.of(context).cardColor.withOpacity(0.5),
                    //               border: Border.all(color: mainColor),
                    //             ),
                    //             child: TextFromFildeComponent(
                    //               controller: maxController,
                    //               keyboardType: TextInputType.number,
                    //
                    //               onChanged: (val) {
                    //                 final newMax = double.tryParse(val) ?? selectedRange.end;
                    //                 if (newMax >= selectedRange.start) {
                    //                   setState(() {
                    //                     selectedRange = RangeValues(selectedRange.start, newMax);
                    //                   });
                    //                 }
                    //               },
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),

                    //  const SizedBox(height: 20),

                    // ✅ زر التطبيق
                    SizedBox(
                      width: double.infinity,
                      child: ButtomComponent(
                        onPressed: () {
                          Navigator.pop(context, selectedRange);
                        },
                        text: "تطبيق",
                      ),
                    ),
                  ],
                ),
              ),
        ),
  );
}

Future<double?> showRatingBottomSheet(
  BuildContext context,
  List<double> ratings,
) {
  return showModalBottomSheet<double>(
    context: context,
    builder:
        (_) => Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "التقييمات:",
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: mainColor),
              ),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: ratings.length,
                  itemBuilder:
                      (_, i) => ListTile(
                        title: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            Text(
                              "${ratings[i]}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        onTap: () => Navigator.pop(context, ratings[i]),
                      ),
                  separatorBuilder: (BuildContext context, int index) {
                    return Container(
                      width: double.infinity,
                      height: 1,
                      color: Theme.of(context).scaffoldBackgroundColor,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
  );
}
