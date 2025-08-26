import 'package:flutter/material.dart';
import 'package:test_shop/features/products/presentation/pages/widget/dropdown_button.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Popular products"),
        Row(children: [DropdownButtonWidget(), DropdownButtonWidget()]),
      ],
    );
  }
}
