import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shoes_app/features/home/models/product_model.dart';
import 'package:shoes_app/features/home/widgets/bottom_nav_bar.dart';
import 'package:shoes_app/features/home/widgets/category_chip.dart';
import 'package:shoes_app/features/home/widgets/product_card.dart';
import 'package:shoes_app/features/home/widgets/section_header.dart';
import '../../details/screens/details_screen.dart';
import '../models/category_model.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  //int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      /*bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),*/
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top bar: menu icon, store location, cart icon with badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: SvgPicture.asset(
                      'assets/icons/drawer.svg',
                      width: 18,
                      height: 18,
                    ),
                  ),
                  Column(
                    children: [
                      const Text(
                        'Store location',
                        style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400, color: Color(0xFF707B81)),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 11, color: Color(0xFFF87265)),
                          const SizedBox(width: 2),
                          const Text(
                            'Mondolibug, Sylhet',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF1A2530),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/cart.svg',
                          width: 24,
                          height: 24,
                        ),
                      ),
                      Positioned(
                        top: 1,
                        right: 3,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF87265),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // search bar
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Looking for shoes',
                    hintStyle: TextStyle(color: Color(0xFF707B81), fontSize: 14,fontWeight: FontWeight.w400),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF707B81),),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // category chips row
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return CategoryChip(
                      icon: cat.icon,
                      name: cat.name,
                      isSelected: _selectedCategory == index,
                      onTap: () => setState(() => _selectedCategory = index),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              SectionHeader(title: 'Popular Shoes', onSeeAll: () {}),

              const SizedBox(height: 16),

              SizedBox(
                height: 201,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: popularShoes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 21),
                  itemBuilder: (context, index) {
                    return ProductCard(product: popularShoes[index]);
                  },
                ),
              ),

              const SizedBox(height: 24),
              // new Arrival
              SectionHeader(title: 'New Arrivals', onSeeAll: () {}),
              const SizedBox(height: 16),

              ...newArrivals.map(
              (product) => GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsScreen(product: product),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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
                                fontSize: 15,
                                fontWeight: FontWeight.bold,),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Hero(
                        tag: product.name,
                        child: Image.asset(product.image, height: 90, fit: BoxFit.contain),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),),
    );
  }
}