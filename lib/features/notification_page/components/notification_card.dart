import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String disc;
  final int isRead;
  const NotificationCard({
    super.key,
    required this.title,
    required this.disc,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Card(
        elevation: isRead==1 ? 1 : 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: isRead==1
            ? (isDark ? Colors.grey[900] : Colors.white)
            : (isDark ? Colors.blueGrey[900] : Colors.blue[50]),
        child: Container(
          decoration: isRead==0
              ? BoxDecoration(
            border: Border(
              left: BorderSide(
                color: mainColor,
                width: 4,
              ),
            ),
          )
              : null,
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: isRead==1 ? Colors.grey[300] : mainColor,
                child: Icon(
                  Icons.notifications,
                  color: isRead ==1? mainColor : Colors.white,
                  size: 25,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                              color: mainColor,
                              fontWeight:
                              isRead==1 ? FontWeight.w500 : FontWeight.bold,
                            ),
                          ),
                        ),
                        if (isRead==0)
                          Container(
                            margin: const EdgeInsets.only(left: 5),
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      disc,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.grey[300] : Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
