import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/featuredCarModel.dart';
import 'brand_cars_page.dart';

class AllBrandsPage extends StatelessWidget {
  const AllBrandsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final brands = FeaturedCarsModel.featuredCarList
        .map((car) => car.carName.split(' ').first)
        .toSet()
        .toList();

    final brandLogos = {
      'BMW': 'assets/icons/logo1.png',
      'Mercedes': 'assets/icons/merc.png',
      'Lamborghini': 'assets/icons/lambo.png',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Brands'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: brands.length,
        itemBuilder: (context, index) {
          final brand = brands[index];
          final logoPath = brandLogos[brand] ?? 'assets/icons/logo1.png'; // Fallback logo

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BrandCarsPage(brandName: brand),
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
                    Image.asset(
                      logoPath,
                      width: 15.w,
                      height: 15.w,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Text(
                        brand,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
