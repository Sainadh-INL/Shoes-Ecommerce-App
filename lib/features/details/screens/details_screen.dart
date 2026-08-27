import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../home/models/product_model.dart';

class DetailsScreen extends StatefulWidget {
  final ProductModel product;
  const DetailsScreen({super.key, required this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _selectedSize = 40;
  int _selectedGalleryIndex = 0;
  String _selectedUnit = 'EU';
  final List<int> sizes = [38, 39, 40, 41, 42, 43];
  final List<String> units = ['EU', 'US', 'UK'];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Top bar ----------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chevron_left, color: Colors.black87),
                    ),
                  ),
                  const Text(
                    "Men's Shoes",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset('assets/icons/cart.svg',height: 24,width: 24,),
                  ),
                ],
              ),
            ),

            // ---------- Image + rotate indicator ----------
            Expanded(
              flex: 4,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // faint ellipse ring behind the shoe
                  Hero(
                    tag: product.name,
                    child: Image.asset(
                      product.image,
                      height: 156,
                      fit: BoxFit.contain,
                    ),
                  ),
                  // rotate drag handle
                  // rotate drag handle — your SVG
                  Positioned(
                    bottom: 24,
                    child: SvgPicture.asset(
                      'assets/icons/circular.svg', // update to your actual filename/path
                      width: 50,
                      height: 65,
                    ),
                  ),
                ],
              ),
            ),

            // ---------- Bottom detail sheet ----------
            Expanded(
              flex: 7,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, -4)),
                  ],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.tag,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF5B9EE1),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Air Jordan is an American brand of basketball \n'
                            'shoes athletic, casual, and style clothing \n'
                            'produced by Nike....',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF707B81),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ---------- Gallery ----------
                      const Text(
                        'Gallery',
                        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 60,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 3, // replace with product.gallery.length if you add that field
                          separatorBuilder: (_, __) => const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            final bool selected = _selectedGalleryIndex == index;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedGalleryIndex = index),
                              child: Container(
                                width: 60,
                                height: 60,
                                //padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF7F8FA),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xFF3E7BFA)
                                        : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                child: Image.asset(
                                  product.image,
                                  height: 21,// swap with a per-thumbnail image if you add a gallery list
                                  fit: BoxFit.contain,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ---------- Size + unit toggle ----------
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Size',
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                          ),
                          Row(
                            children: units.map((unit) {
                              final bool selected = _selectedUnit == unit;
                              return GestureDetector(
                                onTap: () => setState(() => _selectedUnit = unit),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 12),
                                  child: Text(
                                    unit,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: selected ? FontWeight.w500 : FontWeight.normal,
                                      color: selected ? Colors.black87 : Colors.grey,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 45,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: sizes.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 13),
                          itemBuilder: (context, index) {
                            final size = sizes[index];
                            final bool selected = _selectedSize == size;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedSize = size),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 44,
                                decoration: BoxDecoration(
                                  color: selected ? const Color(0xFF5B9EE1) : Color(0xFFF8F9FA),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: selected ? Colors.transparent : Colors.grey.shade300,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '$size',
                                  style: TextStyle(
                                    color: selected ? Colors.white : Colors.black87,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ---------- Bottom price + add to cart ----------
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2)),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Price', style: TextStyle(fontSize: 16, color: Color(0xFF707B81),fontWeight: FontWeight.w500),),
                        const SizedBox(height: 8),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} (size $_selectedSize $_selectedUnit) added to cart'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5B9EE1),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    ),
                    child: const Text('Add To Cart', style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}