import 'package:material_ui/material_ui.dart';

const _icons = <String, IconData>{
  'cleaning': Icons.cleaning_services_outlined,
  'plumbing': Icons.plumbing,
  'electrical': Icons.electrical_services,
  'ac': Icons.ac_unit,
  'moving': Icons.local_shipping_outlined,
  'delivery': Icons.delivery_dining_outlined,
};

IconData categoryIcon(String? key) =>
    _icons[key] ?? Icons.miscellaneous_services_outlined;
