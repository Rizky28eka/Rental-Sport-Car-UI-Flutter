import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Model/featuredCarModel.dart';
import 'filter_page.dart';
import 'widgets/CarsWidget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  List<FeaturedCarsModel> _filteredCars = [];
  String? _selectedBrand;
  RangeValues? _selectedPriceRange;
  bool? _isAvailable;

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
        final brandMatches = _selectedBrand == null ||
            _selectedBrand == 'All' ||
            car.carName.toLowerCase().contains(_selectedBrand!.toLowerCase());
        final searchMatches = car.carName.toLowerCase().contains(query);
        final priceMatches = _selectedPriceRange == null ||
            (car.price >= _selectedPriceRange!.start &&
                car.price <= _selectedPriceRange!.end);
        final availabilityMatches =
            _isAvailable == null || !_isAvailable! || car.isAvailable;

        return brandMatches &&
            searchMatches &&
            priceMatches &&
            availabilityMatches;
      }).toList();
    });
  }

  void _selectBrand(String brand) {
    setState(() {
      if (_selectedBrand == brand) {
        _selectedBrand = null; // Deselect if the same brand is tapped again
      } else {
        _selectedBrand = brand;
      }
      _filterCars();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 5.h,
          ),
          Padding(
            padding: EdgeInsets.only(left: 14.w),
            child: Text(
              'Your Location',
              style: theme.displayLarge!.copyWith(
                fontWeight: FontWeight.w200,
                fontSize: 17.sp,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 6.w,
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 2.h),
                  child: FadeInLeft(
                    delay: const Duration(seconds: 1),
                    from: 100,
                    duration: const Duration(milliseconds: 1000),
                    child: Image.asset(
                      'assets/icons/location.png',
                      color: const Color.fromARGB(255, 255, 164, 7),
                      height: 3.5.h,
                    ),
                  ),
                ),
                SizedBox(
                  width: 3.w,
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 2.h),
                    child: FadeInLeft(
                      delay: const Duration(seconds: 1),
                      from: 100,
                      duration: const Duration(milliseconds: 1000),
                      child: Text(
                        'Bekasi, Bekasi Planet',
                        style: theme.titleLarge!.copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 22.5.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                FadeInRight(
                  from: 100,
                  delay: const Duration(seconds: 1),
                  duration: const Duration(milliseconds: 1000),
                  child: Container(
                    height: 8.h,
                    width: 17.w,
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromARGB(255, 109, 109, 109),
                          width: 1.2),
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                          image: AssetImage(
                            'assets/img/profile.jpg',
                          ),
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 1.5.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Text(
              'Search Your Dream\nSuper Car to Ride',
              style: theme.headlineMedium!.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 20.sp,
                  letterSpacing: 1.2),
            ),
          ),
          SizedBox(
            height: 3.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search Your Dream Car',
                      hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 90, 90, 90),
                          fontWeight: FontWeight.w700,
                          fontSize: 16.5.sp),
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(
                            left: 4.w, top: 0.5.h, bottom: 0.5.h, right: 2.w),
                        child: Image.asset(
                          'assets/icons/search.png',
                          color: const Color.fromARGB(255, 64, 64, 64),
                          height: 3.5.h,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 64, 64, 64),
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color.fromARGB(255, 64, 64, 64),
                        ),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                SizedBox(
                  width: 3.5.w,
                ),
                InkWell(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FilterPage(),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        _selectedBrand = result['brand'];
                        _selectedPriceRange = result['priceRange'];
                        _isAvailable = result['isAvailable'];
                        _filterCars();
                      });
                    }
                  },
                  child: Container(
                    height: 7.2.h,
                    width: 15.w,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 164, 7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Image.asset(
                        'assets/icons/filter1.png',
                        height: 1.h.h,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 2.h,
          ),
          CarsWidget(cars: _filteredCars, onBrandSelected: _selectBrand),
        ],
      ),
    );
  }
}
