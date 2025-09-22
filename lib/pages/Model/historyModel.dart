import 'package:flutter/material.dart';

class HistoryModel {
  final String img;
  final String carName;
  final String pricePerDay;
  final String bookingDate;
  final String status;
  final Color statusColor;

  HistoryModel({
    required this.carName,
    required this.img,
    required this.pricePerDay,
    required this.bookingDate,
    required this.status,
    required this.statusColor,
  });

  static List<HistoryModel> historyList = [
    HistoryModel(
      carName: 'Lamborghini',
      img: 'assets/img/car1.png',
      pricePerDay: '\$250',
      bookingDate: '25 Sep 2025 - 27 Sep 2025',
      status: 'Completed',
      statusColor: Colors.green,
    ),
    HistoryModel(
      carName: 'Mercedes',
      img: 'assets/img/car2.png',
      pricePerDay: '\$200',
      bookingDate: '28 Sep 2025 - 30 Sep 2025',
      status: 'Upcoming',
      statusColor: Colors.blue,
    ),
    HistoryModel(
      carName: 'BMW',
      img: 'assets/img/car3.png',
      pricePerDay: '\$180',
      bookingDate: '01 Oct 2025 - 03 Oct 2025',
      status: 'Cancelled',
      statusColor: Colors.red,
    ),
  ];
}