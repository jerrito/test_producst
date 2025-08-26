import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.productTitle,
    required this.pricing,
    required this.rating,
  });
  final String imageUrl;
  final String productTitle;
  final double pricing, rating;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 130,

          width: MediaQuery.of(context).size.width / 2,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Image.network(imageUrl),
        ),
        SizedBox(height: 10),
        Text(
          productTitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Ghs $pricing", style: TextStyle(fontSize: 15)),
            Row(
              children: [
                Text(rating.toString()),
                Icon(Icons.star, size: 16, color: Colors.amber),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
