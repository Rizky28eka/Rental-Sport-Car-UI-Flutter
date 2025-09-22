import 'package:flutter/material.dart';
import 'package:rentcar_app/pages/detail_page.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../Model/featuredCarModel.dart';

class FeaturedCarsWidget extends StatelessWidget {
  final FeaturedCarsModel items;
  final int index;
  final double? width;
  final bool isVertical;

  const FeaturedCarsWidget({
    super.key,
    required this.index,
    required this.items,
    this.width,
    this.isVertical = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final containerWidth = width ?? 45.w;

    if (isVertical) {
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(index: index, items: items),
            ),
          );
        },
        child: Card(
          margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                Hero(
                  tag: items.carName,
                  child: Image.asset(
                    items.img,
                    width: 30.w,
                    height: 15.h,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        items.carName,
                        style: theme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        items.pricePerDay,
                        style: theme.bodyLarge?.copyWith(color: Colors.grey),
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

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailPage(index: index, items: items),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(right: 4.w),
        width: containerWidth,
        decoration: const BoxDecoration(),
        child: Stack(
          children: [
            Positioned(
              top: 4.h,
              child: Container(
                height: 14.h,
                margin: EdgeInsets.only(right: 4.w),
                width: containerWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(255, 56, 57, 58),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 5.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 6.h,
                        ),
                        Text(
                          items.carName,
                          style: theme.displayLarge!.copyWith(
                            letterSpacing: 0.5,
                            fontSize: 17.5.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(
                          height: 1.h,
                        ),
                        Text(
                          items.pricePerDay,
                          style: theme.displayMedium!.copyWith(
                            letterSpacing: 1.5,
                            fontSize: 18.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 3.5.w,
              child: Hero(
                tag: items.carName,
                child: Container(
                  height: 8.h,
                  margin: EdgeInsets.only(right: 0.w),
                  width: containerWidth - 5.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(items.img),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
