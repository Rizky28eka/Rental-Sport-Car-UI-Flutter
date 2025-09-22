import 'carPartsModel.dart';

class FeaturedCarsModel {
  final String img;
  final String carName;
  final String pricePerDay;
  final double price;
  final bool isAvailable;
  final List<CarPartsModel> carParts;

  FeaturedCarsModel({
    required this.carName,
    required this.img,
    required this.pricePerDay,
    required this.price,
    required this.isAvailable,
    required this.carParts,
  });

  static List<FeaturedCarsModel> featuredCarList = [
    FeaturedCarsModel(
        carName: 'Lamborghini Urus',
        img: 'assets/img/car1.png',
        pricePerDay: '520\$/day',
        price: 520,
        isAvailable: true,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '4 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '265 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '580 HP'),
        ]),
    FeaturedCarsModel(
        carName: 'BMW M7 Series',
        img: 'assets/img/car2.png',
        pricePerDay: '400\$/day',
        price: 400,
        isAvailable: false,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '4 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '250 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '500 HP'),
        ]),
    FeaturedCarsModel(
        carName: 'Ferrari 488 GT',
        img: 'assets/img/car3.png',
        pricePerDay: '490\$/day',
        price: 490,
        isAvailable: true,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '2 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '330 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '660 HP'),
        ]),
    FeaturedCarsModel(
        carName: 'Audi A8',
        img: 'assets/img/car4.png',
        pricePerDay: '645\$/day',
        price: 645,
        isAvailable: true,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '5 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '250 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '460 HP'),
        ]),
    FeaturedCarsModel(
        carName: 'McLaren 720S',
        img: 'assets/img/car5.png',
        pricePerDay: '599\$/day',
        price: 599,
        isAvailable: false,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '2 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '341 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '710 HP'),
        ]),
    FeaturedCarsModel(
        carName: 'Rolls-Royce',
        img: 'assets/img/car6.png',
        pricePerDay: '699\$/day',
        price: 699,
        isAvailable: true,
        carParts: [
          CarPartsModel(
              img: 'assets/img/seat.png',
              carparts1: 'Capacity',
              carparts2: '4 Seats'),
          CarPartsModel(
              img: 'assets/img/part1.png',
              carparts1: 'Max Speed',
              carparts2: '250 KM/h'),
          CarPartsModel(
              img: 'assets/img/part2.png', carparts1: 'Power', carparts2: '563 HP'),
        ]),
  ];
}