import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:rentcar_app/pages/book_car_page.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/featuredCarModel.dart';
import 'widgets/carPartsWidget.dart';

class DetailPage extends StatelessWidget {
  final FeaturedCarsModel items;
  final int index;
  const DetailPage({super.key, required this.index, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: SizedBox(
        height: 100.h,
        child: Stack(
          children: [
            Container(
              height: 45.h,
              width: 100.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/img/bg map.jpg'),
                  fit: BoxFit.cover,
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
                      SizedBox(
                        width: 2.w,
                      ),
                      Text(
                        'Car Details',
                        style: theme.displaySmall!.copyWith(
                            fontSize: 21.sp,
                            color: Colors.black,
                            letterSpacing: 1,
                            fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            CarDetailsSheet(items: items, index: index),
            Positioned(
              top: 18.h,
              left: 10.w,
              child: Hero(
                tag: items.carName,
                child: Image.asset(
                  items.img,
                  height: 25.h,
                  width: 90.w,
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

class CarDetailsSheet extends StatelessWidget {
  const CarDetailsSheet({
    super.key,
    required this.items,
    required this.index,
  });

  final FeaturedCarsModel items;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Positioned(
      top: 35.h,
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
          padding: EdgeInsets.only(left: 6.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 12.h,
              ),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 53, 53, 53),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                      child: Text(
                        'SUV Car', // This should be dynamic
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.amber,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 3.w,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 53, 53, 53),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                      child: Text(
                        'Off Road', // This should be dynamic
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.amber,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Image.asset(
                    'assets/icons/lambo.png', // This should be dynamic
                    height: 6.5.h,
                  ),
                  SizedBox(
                    width: 6.w,
                  )
                ],
              ),
              SizedBox(
                height: 3.h,
              ),
              Row(
                children: [
                  Text(
                    '${items.carName} (2022)',
                    style: theme.headlineMedium!.copyWith(
                      fontSize: 20.sp,
                      color: Colors.white,
                    ),
                  ),
                  if (!items.isAvailable)
                    Padding(
                      padding: EdgeInsets.only(left: 2.w),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        child: Text(
                          'Booked',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(
                height: 2.h,
              ),
              Text(
                items.pricePerDay,
                style: theme.headlineMedium!.copyWith(
                  letterSpacing: 1.5,
                  fontSize: 19.5.sp,
                  color: const Color.fromARGB(255, 255, 196, 0),
                ),
              ),
              SizedBox(
                height: 1.5.h,
              ),
              FadeInLeft(
                child: SizedBox(
                  height: 19.h,
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    scrollDirection: Axis.horizontal,
                    itemCount: items.carParts.length,
                    itemBuilder: (context, index) {
                      final carPart = items.carParts[index];
                      return CarPartsWidget(
                        index: index,
                        caritems: carPart,
                      );
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 4.h,
              ),
              Padding(
                padding: EdgeInsets.only(right: 4.w),
                child: InkWell(
                  onTap: items.isAvailable
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BookCarPage(index: index, items: items),
                            ),
                          );
                        }
                      : null,
                  child: FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: items.isAvailable ? Colors.orange : Colors.grey,
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Text(
                            items.isAvailable ? 'Book Car' : 'Booked',
                            style: theme.headlineMedium!.copyWith(
                              fontSize: 19.sp,
                              color: const Color.fromARGB(255, 53, 53, 53),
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
    );
  }
}
