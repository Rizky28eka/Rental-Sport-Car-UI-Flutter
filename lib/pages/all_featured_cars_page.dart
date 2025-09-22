import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/featuredCarModel.dart';
import 'widgets/featuredCarsWidget.dart';

class AllFeaturedCarsPage extends StatefulWidget {
  const AllFeaturedCarsPage({super.key});

  @override
  State<AllFeaturedCarsPage> createState() => _AllFeaturedCarsPageState();
}

class _AllFeaturedCarsPageState extends State<AllFeaturedCarsPage> {
  final _searchController = TextEditingController();
  List<FeaturedCarsModel> _filteredCars = [];

  @override
  void initState() {
    super.initState();
    _filteredCars = FeaturedCarsModel.featuredCarList;
    _searchController.addListener(_filterCars);
  }

  void _filterCars() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCars = FeaturedCarsModel.featuredCarList.where((car) {
        return car.carName.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Featured Cars'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCars.length,
              itemBuilder: (context, index) {
                final car = _filteredCars[index];
                return FeaturedCarsWidget(
                  items: car,
                  index: index,
                  isVertical: true,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
