import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/featuredCarModel.dart';
import 'Model/historyModel.dart';
import 'Model/notificationModel.dart';
import 'history_page.dart';
import 'widgets/date_time_picker.dart';

class BookCarPage extends StatefulWidget {
  final FeaturedCarsModel items;
  final int index;
  const BookCarPage({super.key, required this.index, required this.items});

  @override
  State<BookCarPage> createState() => _BookCarPageState();
}

class _BookCarPageState extends State<BookCarPage> {
  DateTime _pickupDate = DateTime.now();
  DateTime _dropoffDate = DateTime.now().add(const Duration(days: 1));
  double _totalPrice = 0;

  @override
  void initState() {
    super.initState();
    _calculateTotalPrice();
  }

  void _calculateTotalPrice() {
    final difference = _dropoffDate.difference(_pickupDate).inDays;
    final pricePerDay =
        double.parse(widget.items.pricePerDay.replaceAll('\$/day', ''));
    setState(() {
      _totalPrice = difference * pricePerDay;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: SizedBox(
        height: 100.h,
        child: Stack(
          children: [
            Positioned(
              top: 2.h,
              child: Container(
                height: 35.h,
                width: 100.w,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/img/next bg.png'),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 5.h,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 2.w,
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            size: 24.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 35.h,
              child: SlideInUp(
                child: Container(
                  height: 70.h,
                  width: 100.w,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(45),
                    ),
                    color: Color.fromARGB(255, 22, 21, 21),
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: SlideInUp(
                      duration: const Duration(milliseconds: 1800),
                      delay: const Duration(milliseconds: 100),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 8.h,
                          ),
                          Row(
                            children: [
                              Text(
                                'Rent Details',
                                style: theme.headlineMedium!.copyWith(
                                  letterSpacing: 1.5,
                                  fontSize: 19.5.sp,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                widget.items.pricePerDay,
                                style: theme.headlineMedium!.copyWith(
                                  letterSpacing: 1.5,
                                  fontSize: 19.5.sp,
                                  color: const Color.fromARGB(255, 255, 196, 0),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          DateTimePicker(
                            onDateTimeChanged: (pickup, dropoff) {
                              setState(() {
                                _pickupDate = pickup;
                                _dropoffDate = dropoff;
                                _calculateTotalPrice();
                              });
                            },
                          ),
                          SizedBox(
                            height: 8.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(bottom: 9.h),
                            child: FadeInLeft(
                              delay: const Duration(milliseconds: 500),
                              child: InkWell(
                                onTap: () {
                                  if (widget.items.isAvailable) {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Confirm Booking'),
                                        content: Text(
                                            'Are you sure you want to book ${widget.items.carName}?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              setState(() {
                                                FeaturedCarsModel
                                                    .featuredCarList[
                                                        widget.index] =
                                                    FeaturedCarsModel(
                                                  carName: widget.items.carName,
                                                  img: widget.items.img,
                                                  pricePerDay:
                                                      widget.items.pricePerDay,
                                                  price: widget.items.price,
                                                  isAvailable: false,
                                                  carParts:
                                                      widget.items.carParts,
                                                );
                                              });

                                              HistoryModel.historyList.add(
                                                HistoryModel(
                                                  carName: widget.items.carName,
                                                  img: widget.items.img,
                                                  pricePerDay:
                                                      widget.items.pricePerDay,
                                                  bookingDate:
                                                      '${DateFormat('dd MMM').format(_pickupDate)} - ${DateFormat('dd MMM yyyy').format(_dropoffDate)}',
                                                  status: 'Upcoming',
                                                  statusColor: Colors.blue,
                                                ),
                                              );
                                              NotificationModel
                                                  .notificationList
                                                  .add(
                                                NotificationModel(
                                                  title:
                                                      'Booking Confirmed!',
                                                  message:
                                                      'Your booking for ${widget.items.carName} has been confirmed.',
                                                  time: 'Just now',
                                                ),
                                              );
                                              Navigator.pushAndRemoveUntil(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const HistoryPage(),
                                                ),
                                                (route) => false,
                                              );
                                            },
                                            child: const Text('Confirm'),
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Car Not Available'),
                                        content: Text(
                                            'Sorry, ${widget.items.carName} is already booked.'),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: const Text('OK'),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: widget.items.isAvailable
                                        ? Colors.orange
                                        : Colors.grey,
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(17.0),
                                      child: Text(
                                        widget.items.isAvailable
                                            ? 'Proceed to Payment (${_totalPrice.toStringAsFixed(2)})'
                                            : 'Booked',
                                        style: theme.headlineMedium!.copyWith(
                                          fontSize: 18.sp,
                                          color: const Color.fromARGB(
                                              255, 53, 53, 53),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 18.h,
              child: Hero(
                tag: widget.items.carName,
                child: Image.asset(
                  widget.items.img,
                  height: 25.h,
                  width: 100.w,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}