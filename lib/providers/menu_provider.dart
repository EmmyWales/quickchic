import 'package:flutter/material.dart';
import 'package:quickchic/models/chicken..dart';


class MenuProvider with ChangeNotifier {
  final List<Chicken> _menu = [
    Chicken(
      id: '1',
      name: 'Grilled Chicken',
      price: 12.99,
      image: 'assets/images/grilled.png',
      description: 'Deliciously grilled chicken with spicy sauce.',
    ),
    Chicken(
      id: '2',
      name: 'Crispy Wings',
      price: 9.50,
      image: 'assets/images/wings.png',
      description: 'Crispy fried wings with chili dip.',
    ),
    Chicken(
      id: '3',
      name: 'Roasted Chicken',
      price: 14.75,
      image: 'assets/images/roast.png',
      description: 'Tender roasted chicken seasoned with herbs.',
    ),
  ];

  List<Chicken> get menu => _menu;
}
