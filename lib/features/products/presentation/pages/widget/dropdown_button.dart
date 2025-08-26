import 'package:flutter/material.dart';

class DropdownButtonWidget extends StatelessWidget {
  const DropdownButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      underline: SizedBox.shrink(),
      icon: Icon(Icons.keyboard_arrow_down_rounded),
      items: [DropdownMenuItem(child: Text("data"))],
      onChanged: (v) {},
    );
  }
}
