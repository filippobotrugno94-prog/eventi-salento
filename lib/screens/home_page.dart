import 'package:flutter/material.dart';
import '../models/event_category.dart';
import '../widgets/category_card.dart';
import '../widgets/event_card.dart';
import '../widgets/hero_banner.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  static const categories = [
    EventCategory(
      name: 'Sagre',
      icon: Icons.local_dining_rounded,
      color: Color(0xFFFFB300),
    ),
    EventCategory(
      name: 'Religiosi',
      icon: Icons.church_rounded,
      color: Color(0xFF08A8C2),
    ),
    EventCategory(
      name: 'Concerti',
      icon: Icons.music_note_rounded,
      color: Color(0xFFE84B7A),
    ),
    EventCategory(
      name: 'Fiere',
      icon: Icons.storefront_rounded,
      color: Color(0xFF7257D8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: selectedIndex == 0
            ? const _HomeContent()
            : _PlaceholderPage(index: selectedIndex),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() => selectedIndex = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Cerca',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map_rounded),
            label: 'Mappa',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Preferiti',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF1167D8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Eventi Salento',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF14213A),
                      ),
                    ),
                    Text(
                      'Provincia di Lecce',
                      style: TextStyle(
                        color: Color(0xFF65738A),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
              ),
            ],
          ),
          const SizedBox(height: 22),
          TextField(
            decoration: InputDecoration(
              hintText: 'Cerca un evento o un comune...',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1167D8),
                  Color(0xFF0AA9C0),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(26),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Scopri gli eventi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Sagre, feste religiose, concerti e fiere in tutta la provincia di Lecce.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 18),
                _ExploreButton(),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Categorie',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              color: Color(0xFF14213A),
            ),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _HomePageState.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.12,
            ),
            itemBuilder: (context, index) {
              final category = _HomePageState.categories[index];
              return CategoryCard(
                category: category,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Categoria: ${category.name}')),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Prossimi eventi',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF14213A),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Vedi tutti'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const EventCard(
            title: 'Sagra dei sapori salentini',
            place: 'Lecce',
            date: '3 agosto',
            category: 'Sagra',
            color: Color(0xFFFFB300),
            icon: Icons.local_dining_rounded,
          ),
          const EventCard(
            title: 'Festa patronale di Santa Maria',
            place: 'Otranto',
            date: '5 agosto',
            category: 'Religioso',
            color: Color(0xFF08A8C2),
            icon: Icons.church_rounded,
          ),
          const EventCard(
            title: 'Concerto sotto le stelle',
            place: 'Gallipoli',
            date: '9 agosto',
            category: 'Concerto',
            color: Color(0xFFE84B7A),
            icon: Icons.music_note_rounded,
          ),
        ],
      ),
    );
  }
}

class _ExploreButton extends StatelessWidget {
  const _ExploreButton();

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () {},
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFFFC107),
        foregroundColor: const Color(0xFF14213A),
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
      ),
      child: const Text(
        'Esplora eventi',
        style: TextStyle(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    const titles = ['Home', 'Cerca', 'Mappa', 'Preferiti'];

    return Center(
      child: Text(
        titles[index],
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
