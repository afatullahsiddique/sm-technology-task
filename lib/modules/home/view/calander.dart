import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class TaskCalendarScreen extends StatefulWidget {
  @override
  _TaskCalendarScreenState createState() => _TaskCalendarScreenState();
}

class _TaskCalendarScreenState extends State<TaskCalendarScreen> {
  DateTime selectedDay = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: selectedTime);
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAM = selectedTime.period == DayPeriod.am;
    final formattedTime = selectedTime.format(context);

    return Scaffold(
      backgroundColor: Color(0xFF0F1120),
      appBar: AppBar(
        backgroundColor: Color(0xFF0F1120),
        elevation: 0,
        leading: Icon(Icons.arrow_back_ios, color: Colors.white),
        title: Text("See Your Task", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: selectedDay,
              calendarFormat: CalendarFormat.month,
              onDaySelected: (selected, focused) {
                setState(() {
                  selectedDay = selected;
                });
              },
              selectedDayPredicate: (day) => isSameDay(day, selectedDay),
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: Colors.white12,
                  shape: BoxShape.circle,
                ),
                weekendTextStyle: TextStyle(color: Colors.grey),
                defaultTextStyle: TextStyle(color: Colors.white),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(color: Colors.white, fontSize: 16),
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.white),
                rightChevronIcon: Icon(
                    Icons.chevron_right, color: Colors.white),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(color: Colors.grey),
                weekendStyle: TextStyle(color: Colors.grey),
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text("Time",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                Spacer(),
                GestureDetector(
                  onTap: () => _selectTime(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white10,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Text(formattedTime, style: TextStyle(color: Colors
                            .white)),
                        SizedBox(width: 10),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            color: isAM ? Colors.white24 : Colors.transparent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text("AM", style: TextStyle(
                              color: Colors.white)),
                        ),
                        SizedBox(width: 4),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            color: !isAM ? Colors.white24 : Colors.transparent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text("PM", style: TextStyle(
                              color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}