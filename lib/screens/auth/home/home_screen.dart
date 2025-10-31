import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
  'All',
  'Electronics',
  'Mobiles',
  'Laptops',
  'Fashion',
  'Men',
  'Women',
  'Kids',
  'Home & Kitchen',
  'Beauty',
  'Sports',
  'Toys',
  'Groceries',
  'Books',
  'Automotive',
];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Normal AppBar (fixed, no color change)
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SvgPicture.asset(
            'assets/svg/logo.svg',
            height: 28,
            width: 28,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),

      // 🔹 Body: only category bar hides on scroll (no color change)
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 🔸 Category bar with hide/show effect
            SliverAppBar(
              pinned: false,
              floating: true,
              snap: true,
              backgroundColor:
                  Theme.of(context).appBarTheme.backgroundColor, // 👈 same as appbar
              automaticallyImplyLeading: false,
              toolbarHeight: 0,
              elevation: 0,
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(46), // adjusted to remove overflow
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: List.generate(categories.length, (index) {
                        final bool isSelected = selectedIndex == index;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.black
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                categories[index],
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),

            // 🔹 Scrollable content
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Item #$index — ${categories[selectedIndex]}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  );
                },
                childCount: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}