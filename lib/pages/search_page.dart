import 'package:demoo/Utils/Color.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final List<String> _recentSearches = [
    'Black Shoes',
    'Men\'s T-Shirts',
    'Running Gear',
    'Puma Cali',
  ];

  final List<String> _popularKeywords = [
    'Basketball',
    'RS-X',
    'Dresses',
    'Fitness',
    'Suede',
    'Kids Sneakers',
    'Sale',
  ];

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: <Widget>[
          _buildSearchAppBar(),
          
          SliverList(
            delegate: SliverChildListDelegate(
              [
                const SizedBox(height: 20),
                _buildSectionTitle('Recent Searches', showClear: true),
                _buildChipList(_recentSearches, icon: Icons.history),

                const SizedBox(height: 30),
                _buildSectionTitle('Popular Keywords'),
                _buildChipList(_popularKeywords, isPopular: true),

                const SizedBox(height: 30),
                _buildSuggestedProductsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAppBar() {
    return SliverAppBar(
      floating: true,
      pinned: true,
      snap: true,
      automaticallyImplyLeading: false,

      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Search for products, collections...',
              hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: PUMAPrimaryColor),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear, color: PUMAPrimaryColor),
                onPressed: () {
                   _searchController.clear();
                },
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.only(top: 15),
            ),
            onSubmitted: (value) {
              print('Searching for: $value');
            },
          ),
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        color: PUMAPrimaryColor,
        onPressed: () => Navigator.pop(context),
      ),
      backgroundColor: Colors.white,
      elevation: 0.5,
    );
  }

  Widget _buildSectionTitle(String title, {bool showClear = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: PUMAPrimaryColor,
            ),
          ),
          if (showClear)
            TextButton(
              onPressed: () {
                setState(() {
                  _recentSearches.clear();
                });
              },
              child: const Text(
                'Clear All',
                style: TextStyle(color: PUMASecondaryColor, fontSize: 14),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildChipList(List<String> items, {IconData? icon, bool isPopular = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: items.map((keyword) {
          return ActionChip(
            avatar: isPopular
                ? const Icon(Icons.local_fire_department, size: 18, color: PUMASecondaryColor)
                : (icon != null ? Icon(icon, size: 18, color: PUMAPrimaryColor) : null),
            label: Text(
              keyword,
              style: TextStyle(
                color: isPopular ? PUMASecondaryColor : PUMAPrimaryColor,
                fontWeight: isPopular ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            backgroundColor: isPopular ? Colors.white : Colors.grey.shade100,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isPopular ? PUMASecondaryColor : Colors.grey.shade300,
                width: 1,
              ),
            ),
            onPressed: () {
              print('Tapped: $keyword');
            },
          );
        }).toList(),
      ),
    );
  }
  
  Widget _buildSuggestedProductsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Explore Top Picks',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: PUMAPrimaryColor,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              _buildProductTeaser(
                'New Arrivals',
                'Fresh styles for the season.',
                Colors.blue.shade100,
                Icons.whatshot,
              ),
              _buildProductTeaser(
                'Puma Favorites',
                'Classics that never go out of style.',
                Colors.grey.shade100,
                Icons.star,
              ),
              _buildProductTeaser(
                'Exclusive Drops',
                'Limited edition releases.',
                PUMASecondaryColor.withOpacity(0.1),
                Icons.lock,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProductTeaser(String title, String subtitle, Color color, IconData icon) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, size: 36, color: PUMAPrimaryColor),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: PUMAPrimaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: PUMAPrimaryColor.withOpacity(0.7),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}