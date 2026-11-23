import 'package:flutter/material.dart';

IconData iconForCategory(String key) => switch (key) {
  'wrench' => Icons.build_outlined,
  'zap' => Icons.bolt_outlined,
  'sparkles' => Icons.cleaning_services_outlined,
  'car' => Icons.directions_car_outlined,
  'droplet' => Icons.water_drop_outlined,
  'truck' => Icons.local_shipping_outlined,
  'heart' => Icons.favorite_border,
  'book-open' => Icons.menu_book_outlined,
  _ => Icons.storefront_outlined,
};
