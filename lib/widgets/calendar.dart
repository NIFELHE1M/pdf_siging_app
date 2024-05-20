import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarHome extends StatelessWidget {
  final DateTime _date = DateTime.now();

  final List<String> months = [
    "Jan".tr,
    "Feb".tr,
    "Mar".tr,
    "Apr".tr,
    "May".tr,
    "Jun".tr,
    "Jul".tr,
    "Aug".tr,
    "Sep".tr,
    "Oct".tr,
    "Nov".tr,
    "Dec".tr
  ];

  final List<String> days = [
    "Mon".tr,
    "Tue".tr,
    "Wed".tr,
    "Thu".tr,
    "Fri".tr,
    "Sat".tr,
    "Sun".tr,
  ];

  CalendarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          // Mobile layout
          return buildMobileLayout(context);
        } else {
          // Web layout
          return buildWebcelender(context);
        }
      },
    );
  }

  Widget buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(
              Icons.calendar_month_outlined,
            ),
            const SizedBox(width: 5),
            Text(
              "${_date.day} ${months[_date.month - 1]} ${_date.year}",
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                spreadRadius: 2,
              )
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(days.length, (index) {
              final date = _date.add(Duration(days: index - _date.weekday + 1));
              final iscurrentdate = date.day == _date.day;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                decoration: BoxDecoration(
                  color: iscurrentdate ? const Color.fromARGB(255, 158, 248, 229) : null,
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 45,
                child: Column(
                  children: [
                    Text(
                      days[index],
                      style: iscurrentdate
                          ? const TextStyle(color: Colors.black54)
                          : null,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "${date.day}",
                      style: iscurrentdate
                          ? const TextStyle(color: Colors.black54)
                          : null,
                    )
                  ],
                ),
              );
            }),
          ),
        )
      ],
    );
  }

 Widget buildWebcelender(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(10.0),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey), // Adding border
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Icon(
              Icons.calendar_month_outlined,
            ),
            const SizedBox(width: 5),
            Text(
              "${_date.day} ${months[_date.month - 1]} ${_date.year}",
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7, // 7 days for each row
            crossAxisSpacing: 4.0,
            mainAxisSpacing: 4.0,
          ),
          itemCount: daysInMonth(_date.month, _date.year),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            DateTime currentDate = DateTime(_date.year, _date.month, index + 1);
            bool isCurrentDate = currentDate.day == _date.day;
            return Container(
              decoration: BoxDecoration(
                color: isCurrentDate ? const Color.fromARGB(255, 158, 248, 229) : null,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    days[currentDate.weekday - 1],
                    style: isCurrentDate ? const TextStyle(color: Colors.black54) : null,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${currentDate.day}",
                    style: isCurrentDate ? const TextStyle(color: Colors.black54) : null,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    ),
  );
}


  int daysInMonth(int month, int year) {
    return DateTime(year, month + 1, 0).day;
  }
}
