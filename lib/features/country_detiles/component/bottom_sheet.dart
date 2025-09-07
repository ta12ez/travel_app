import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/country_detiles/model/contry_ditailes_model.dart';

Future<int?> showActivityBottomSheet(BuildContext context, List<ActivityModel> activities) {
  return showModalBottomSheet<int>(
    context: context,
    builder: (_) => Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "الأنشطة:",
            style: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(color: mainColor),
          ),
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: activities.length,
              itemBuilder: (_, i) => ListTile(
                title: Text("${activities[i].name}", style: Theme.of(context).textTheme.bodyMedium),
                onTap: () => Navigator.pop(context, activities[i].id),
              ), separatorBuilder: (BuildContext context, int index) {
              return Container(width: double.infinity,height: 1,color: Theme.of(context).scaffoldBackgroundColor,);

            },
            ),
          ),
        ],
      ),
    ),
  );
}

Future<RangeValues?> showPriceBottomSheet(BuildContext context) {
  RangeValues selectedRange = const RangeValues(0, 1000000);
  return showModalBottomSheet<RangeValues>(
    context: context,
    builder: (_) => StatefulBuilder(
      builder: (c, setState) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
           Text("اختر نطاق السعر", style: Theme.of(context).textTheme.titleSmall,),
          RangeSlider(
            activeColor: mainColor,
            values: selectedRange,
            min: 0,
            max: 1000000,
            divisions: 1000,

            labels: RangeLabels("s.p${selectedRange.start.round()}", "s.p${selectedRange.end.round()}",),
            inactiveColor: Colors.grey.withOpacity(0.1),
            onChanged: (v) => setState(() => selectedRange = v),
          ),
          ElevatedButton(

              onPressed: () => Navigator.pop(context, selectedRange), child: const Text("تطبيق",style: TextStyle(color: mainColor),))
        ]),
      ),
    ),
  );
}

Future<double?> showRatingBottomSheet(BuildContext context, List<double> ratings) {
  return showModalBottomSheet<double>(
    context: context,
    builder: (_) => Padding(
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
              itemBuilder: (_, i) => ListTile(
                title: Row(
                  children: [
                    Icon(Icons.star,color: Colors.amber,size: 20,),
                    Text("${ratings[i]}",style: Theme.of(context).textTheme.bodyMedium,),
                  ],
                ),
                onTap: () => Navigator.pop(context, ratings[i]),
              ), separatorBuilder: (BuildContext context, int index) {
              return Container(width: double.infinity,height: 1,color: Theme.of(context).scaffoldBackgroundColor,);

            },
            ),
          ),
        ],
      ),
    ),
  );
}
