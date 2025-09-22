import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class DateTimePicker extends StatefulWidget {
  final void Function(DateTime, DateTime) onDateTimeChanged;

  const DateTimePicker({super.key, required this.onDateTimeChanged});

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  DateTime _pickupDate = DateTime.now();
  TimeOfDay _pickupTime = TimeOfDay.now();
  DateTime _dropoffDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _dropoffTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CalenderandTimeWidget(
          title: 'Pick-up-Date',
          date: _pickupDate,
          time: _pickupTime,
          onDateChanged: (date) {
            setState(() {
              _pickupDate = date;
              widget.onDateTimeChanged(_getPickupDateTime(), _getDropoffDateTime());
            });
          },
          onTimeChanged: (time) {
            setState(() {
              _pickupTime = time;
              widget.onDateTimeChanged(_getPickupDateTime(), _getDropoffDateTime());
            });
          },
        ),
        SizedBox(height: 2.h),
        CalenderandTimeWidget(
          title: 'Drop-off-Date',
          date: _dropoffDate,
          time: _dropoffTime,
          onDateChanged: (date) {
            setState(() {
              _dropoffDate = date;
              widget.onDateTimeChanged(_getPickupDateTime(), _getDropoffDateTime());
            });
          },
          onTimeChanged: (time) {
            setState(() {
              _dropoffTime = time;
              widget.onDateTimeChanged(_getPickupDateTime(), _getDropoffDateTime());
            });
          },
        ),
      ],
    );
  }

  DateTime _getPickupDateTime() {
    return DateTime(_pickupDate.year, _pickupDate.month, _pickupDate.day, _pickupTime.hour, _pickupTime.minute);
  }

  DateTime _getDropoffDateTime() {
    return DateTime(_dropoffDate.year, _dropoffDate.month, _dropoffDate.day, _dropoffTime.hour, _dropoffTime.minute);
  }
}

class CalenderandTimeWidget extends StatelessWidget {
  final String title;
  final DateTime date;
  final TimeOfDay time;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<TimeOfDay> onTimeChanged;

  const CalenderandTimeWidget({
    super.key,
    required this.title,
    required this.date,
    required this.time,
    required this.onDateChanged,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Row(
      children: [
        GestureDetector(
          onTap: () => _showCalendarPicker(context),
          child: Container(
            height: 8.h,
            width: 43.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color.fromARGB(255, 37, 53, 61),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/calendar.png',
                    height: 3.h,
                    color: Colors.amber,
                  ),
                  SizedBox(width: 3.w),
                  Container(
                    height: 4.h,
                    width: 1.5,
                    color: Colors.grey,
                  ),
                  const Spacer(),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: theme.displayLarge!.copyWith(
                          color: const Color.fromARGB(255, 207, 207, 207),
                          fontSize: 17.sp,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        DateFormat('EEE, d, y').format(date),
                        style: theme.displayLarge!.copyWith(
                          fontSize: 16.5.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () => _showTimePicker(context),
          child: Container(
            height: 8.h,
            width: 43.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color.fromARGB(255, 37, 53, 61),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/time.png',
                    height: 3.h,
                    color: Colors.amber,
                  ),
                  SizedBox(width: 3.w),
                  Container(
                    height: 4.h,
                    width: 1.5,
                    color: Colors.grey,
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Time', // Replace with your custom time widget string
                        style: theme.displayLarge!.copyWith(
                          fontSize: 16.1.sp,
                          color: const Color.fromARGB(255, 207, 207, 207),
                        ),
                      ),
                      Text(
                        time.format(context),
                        style: theme.displayLarge!.copyWith(
                          fontSize: 17.5.sp,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showCalendarPicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.amber,
              onPrimary: Colors.black,
              onSurface: Color.fromARGB(255, 37, 53, 61),
            ),
            textTheme: Theme.of(context).textTheme.copyWith(
                  titleLarge: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 26.sp,
                      ),
                ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != date) {
      onDateChanged(picked);
    }
  }

  void _showTimePicker(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: time,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.teal,
              surface: Color.fromARGB(255, 37, 53, 61),
              onPrimary: Colors.white,
              onSurface: Color.fromARGB(255, 37, 53, 61),
            ),
            textTheme: Theme.of(context).textTheme.copyWith(
                  titleLarge: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 26.sp,
                      ),
                ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != time) {
      onTimeChanged(picked);
    }
  }
}
