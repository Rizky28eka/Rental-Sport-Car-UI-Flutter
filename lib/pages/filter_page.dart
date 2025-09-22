
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String? _selectedBrand;
  RangeValues _selectedPriceRange = const RangeValues(100, 1000);
  bool _isAvailable = false;

  final List<String> _brands = [
    'All',
    'BMW',
    'Mercedes',
    'Lamborghini',
    'Ferrari',
    'Porsche',
    'Tesla'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Filter Options', style: theme.headlineMedium),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Brand', style: theme.headlineSmall),
            SizedBox(height: 2.h),
            Wrap(
              spacing: 3.w,
              children: _brands.map((brand) {
                return ChoiceChip(
                  label: Text(brand),
                  selected: _selectedBrand == brand,
                  onSelected: (selected) {
                    setState(() {
                      _selectedBrand = selected ? brand : null;
                    });
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 4.h),
            Text('Price Range', style: theme.headlineSmall),
            RangeSlider(
              values: _selectedPriceRange,
              min: 100,
              max: 1000,
              divisions: 9,
              labels: RangeLabels(
                '\$${_selectedPriceRange.start.round()}',
                '\$${_selectedPriceRange.end.round()}',
              ),
              onChanged: (values) {
                setState(() {
                  _selectedPriceRange = values;
                });
              },
            ),
            SizedBox(height: 4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Available Now', style: theme.headlineSmall),
                Switch(
                  value: _isAvailable,
                  onChanged: (value) {
                    setState(() {
                      _isAvailable = value;
                    });
                  },
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Return the selected filter values to the previous page
                  Navigator.pop(context, {
                    'brand': _selectedBrand,
                    'priceRange': _selectedPriceRange,
                    'isAvailable': _isAvailable,
                  });
                },
                child: const Text('Apply Filters'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
