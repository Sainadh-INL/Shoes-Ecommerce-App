import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../details/screens/details_screen.dart';
import '../../favorite/services/changenotifier_service.dart';
import '../models/product_model.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;
  final double width;
  final VoidCallback? onAdd;

  const ProductCard({
    super.key,
    required this.product,
    this.width = 160,
    this.onAdd,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  void initState() {
    super.initState();
    FavoritesService.instance.addListener(_onFavoritesChanged);
  }

  @override
  void dispose() {
    FavoritesService.instance.removeListener(_onFavoritesChanged);
    super.dispose();
  }

  void _onFavoritesChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final bool isFav = FavoritesService.instance.isFavorite(product);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailsScreen(product: product)),
            );
          },
          child: Container(
            width: widget.width,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Hero(
                    tag: product.name,
                    child: Image.asset(product.image, height: 80, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  product.tag,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF3E7BFA),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),

        // heart icon — top-left
        Positioned(
          top: 8,
          left: 8,
          child: GestureDetector(
            onTap: () => FavoritesService.instance.toggleFavorite(product),
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                size: 15,
                color: isFav ? Colors.red : Colors.black54,
              ),
            ),
          ),
        ),

        // add button — bottom-right (unchanged from before)
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: widget.onAdd,
            child: SizedBox(
              width: 34,
              height: 35.5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset('assets/svg/icons/add_button_shape.svg', width: 34, height: 35.5),
                  const Icon(Icons.add, color: Colors.white, size: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}