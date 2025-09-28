
import 'package:demoo/Utils/Color.dart';
import 'package:demoo/models/model.dart';
import 'package:flutter/material.dart';

class SuggestedItem extends StatelessWidget {
  final Model eComerceItems;
  final Size size;
  const SuggestedItem({super.key, required this.eComerceItems, required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Product Image
        Container(
          width: size.width * 0.4,
          height: size.width * 0.4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: fbackgroundColor1,
            image: DecorationImage(
              image: AssetImage(eComerceItems.image),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.topRight,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: const Color.fromARGB(66, 96, 96, 96),
                child: const Icon(Icons.favorite_border, color: Colors.white),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        /// Brand and Rating Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Puma  ", // Replace with dynamic brand if available
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            Row(
              children: [
                Text(
                  eComerceItems.rating.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  "(${eComerceItems.reviews})",
                  style: const TextStyle(color: Colors.black26, fontSize: 12),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 4),

        /// Product Name
        SizedBox(
          width: size.width * 0.4,
          child: Text(
            eComerceItems.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 4),

        /// Price
        Text(
          "\$${eComerceItems.price.toString()}.00",
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (eComerceItems.isCheck ==true)
          Text(
            "\$${eComerceItems.price + 170 }.00",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black26,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}
