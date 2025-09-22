import 'package:flutter/material.dart';
import 'package:rentcar_app/pages/Model/featuredCarModel.dart';
import 'package:rentcar_app/pages/widgets/featuredCarsWidget.dart';

class BrandCarsPage extends StatelessWidget {
  final String brandName;

  const BrandCarsPage({super.key, required this.brandName});

  @override
  Widget build(BuildContext context) {
    final carsOfBrand = FeaturedCarsModel.featuredCarList
        .where((car) => car.carName.startsWith(brandName))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(brandName),
      ),
      body: ListView.builder(
        itemCount: carsOfBrand.length,
        itemBuilder: (context, index) {
          return FeaturedCarsWidget(
            items: carsOfBrand[index],
            index: index,
          );
        },
      ),
    );
  }
}
