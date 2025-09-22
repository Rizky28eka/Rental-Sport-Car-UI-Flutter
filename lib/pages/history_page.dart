
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/historyModel.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking History', style: theme.headlineSmall),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: HistoryModel.historyList.isEmpty
          ? Center(
              child: Text(
                'No booking history found.',
                style: theme.bodyLarge,
              ),
            )
          : ListView.builder(
              itemCount: HistoryModel.historyList.length,
              itemBuilder: (context, index) {
                final historyItem = HistoryModel.historyList[index];
                return FadeInUp(
                  duration: const Duration(milliseconds: 500),
                  delay: Duration(milliseconds: 100 * index),
                  child: BookingHistoryItem(
                    carName: historyItem.carName,
                    bookingDate: historyItem.bookingDate,
                    status: historyItem.status,
                    statusColor: historyItem.statusColor,
                    imageUrl: historyItem.img,
                  ),
                );
              },
            ),
    );
  }
}

class BookingHistoryItem extends StatelessWidget {
  const BookingHistoryItem({
    super.key,
    required this.carName,
    required this.bookingDate,
    required this.status,
    required this.statusColor,
    required this.imageUrl,
  });

  final String carName;
  final String bookingDate;
  final String status;
  final Color statusColor;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(
            imageUrl,
            height: 10.h,
            width: 20.w,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  carName,
                  style: theme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 1.h),
                Text(
                  bookingDate,
                  style: theme.bodyMedium?.copyWith(color: Colors.grey),
                ),
                SizedBox(height: 1.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    style: theme.bodySmall?.copyWith(color: statusColor, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
