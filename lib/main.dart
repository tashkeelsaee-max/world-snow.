
import 'package:flutter/material.dart';

void main() {
  runApp(const WorldSnowApp());
}

const Color navy = Color(0xFF080F20);
const Color panel = Color(0xFF121E35);
const Color blue = Color(0xFF55B8FF);
const Color ice = Color(0xFFB8E7FF);

class WorldSnowApp extends StatelessWidget {
  const WorldSnowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'World Snow',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class Movie {
  final String title;
  final String category;
  final String description;
  final String duration;
  final IconData icon;
  final List<Color> colors;

  const Movie({
    required this.title,
    required this.category,
    required this.description,
    required this.duration,
    required this.icon,
    required this.colors,
  });
}

const List<Movie> movies = [
  Movie(
    title: 'Frozen Kingdom',
    category: 'Adventure',
    description: 'An unforgettable journey through a mysterious frozen world.',
    duration: '2h 10m',
    icon: Icons.ac_unit,
    colors: [Color(0xFF075985), Color(0xFF172554)],
  ),
  Movie(
    title: 'Dark Horizon',
    category: 'Action',
    description: 'A thrilling adventure beyond the limits of imagination.',
    duration: '1h 55m',
    icon: Icons.nightlight_round,
    colors: [Color(0xFF581C87), Color(0xFF111827)],
  ),
  Movie(
    title: 'Lost Galaxy',
    category: 'Sci-Fi',
    description: 'Discover the secrets of a distant galaxy.',
    duration: '2h 05m',
    icon: Icons.auto_awesome,
    colors: [Color(0xFF164E63), Color(0xFF312E81)],
  ),
  Movie(
    title: 'Wild Journey',
    category: 'Adventure',
    description: 'A journey through beautiful and dangerous lands.',
    duration: '1h 45m',
    icon: Icons.landscape,
    colors: [Color(0xFF166534), Color(0xFF0F172A)],
  ),
  Movie(
    title: 'The Last Star',
    category: 'Drama',
    description: 'A story of hope, courage and new beginnings.',
    duration: '1h 50m',
    icon: Icons.star,
    colors: [Color(0xFF92400E), Color(0xFF312E81)],
  ),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    MoviesScreen(),
    ShortsScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        height: 70,
        backgroundColor: panel,
        indicatorColor: blue.withOpacity(0.18),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: blue),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie, color: blue),
            label: 'Movies',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            selectedIcon: Icon(Icons.play_circle, color: blue),
            label: 'Shorts',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: blue),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// BRAND HEADER

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [blue, Color(0xFF2455B8)],
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.ac_unit,
            color: Colors.white,
            size: 27,
          ),
        ),
        const SizedBox(width: 11),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'WORLD SNOW',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              'YOUR WORLD. YOUR ENTERTAINMENT.',
              style: TextStyle(
                fontSize: 8,
                color: ice,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
        ),
      ],
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          const BrandHeader(),
          const SizedBox(height: 25),

          const Text(
            'Welcome to your',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const Text(
            'Entertainment World.',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),

          Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF075985),
                  Color(0xFF172554),
                  Color(0xFF10172B),
                ],
              ),
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: 20,
                  top: 35,
                  child: Icon(
                    Icons.ac_unit,
                    size: 125,
                    color: Color(0x557EDBFF),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'WORLD SNOW ORIGINAL',
                        style: TextStyle(
                          color: ice,
                          fontSize: 10,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'FROZEN\nKINGDOM',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 9),
                      const Text(
                        'Discover a new world of stories.',
                        style: TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () {
                          openMovie(context, movies[0]);
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Watch now'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: navy,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 27),
          const SectionTitle(title: 'Explore Categories'),
          const SizedBox(height: 13),

          const Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              CategoryChip(label: 'Action', icon: Icons.bolt),
              CategoryChip(label: 'Drama', icon: Icons.theaters),
              CategoryChip(label: 'Comedy', icon: Icons.mood),
              CategoryChip(label: 'Sci-Fi', icon: Icons.rocket),
              CategoryChip(label: 'Adventure', icon: Icons.explore),
            ],
          ),

          const SizedBox(height: 27),
          const SectionTitle(title: 'Trending Movies'),
          const SizedBox(height: 13),
          MovieList(items: movies),

          const SizedBox(height: 25),
          const SectionTitle(title: 'Popular This Week'),
          const SizedBox(height: 13),
          MovieList(items: movies.reversed.toList()),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// MOVIES SCREEN

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          const BrandHeader(),
          const SizedBox(height: 25),
          const Text(
            'Explore Movies',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Discover stories from around the world.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: movies.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.72,
              crossAxisSpacing: 13,
              mainAxisSpacing: 15,
            ),
            itemBuilder: (context, index) {
              return MovieCard(movie: movies[index]);
            },
          ),
        ],
      ),
    );
  }
}

// SHORTS SCREEN

class ShortsScreen extends StatefulWidget {
  const ShortsScreen({super.key});

  @override
  State<ShortsScreen> createState() => _ShortsScreenState();
}

class _ShortsScreenState extends State<ShortsScreen> {
  final PageController controller = PageController();
  int current = 0;

  final List<List<Color>> shortColors = [
    [Color(0xFF164E63), Color(0xFF172554)],
    [Color(0xFF581C87), Color(0xFF111827)],
    [Color(0xFF166534), Color(0xFF0F172A)],
  ];

  final List<String> titles = [
    'Explore the World',
    'Amazing Universe',
    'Nature is Beautiful',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          PageView.builder(
            controller: controller,
            scrollDirection: Axis.vertical,
            itemCount: titles.length,
            onPageChanged: (index) {
              setState(() => current = index);
            },
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: shortColors[index],
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.play_circle_outline,
                        size: 105,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      bottom: 45,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titles[index],
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          const Text('@worldsnow_creator'),
                          const SizedBox(height: 10),
                          const Text('Discover something amazing ✨'),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 17,
                      bottom: 65,
                      child: Column(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.favorite_border, size: 32),
                          ),
                          const Text('Like'),
                          const SizedBox(height: 15),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.comment_outlined, size: 30),
                          ),
                          const Text('Comment'),
                          const SizedBox(height: 15),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.share_outlined, size: 30),
                          ),
                          const Text('Share'),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            top: 15,
            left: 20,
            child: Text(
              'WORLD SHORTS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                shadows: [
                  Shadow(color: Colors.black.withOpacity(0.7), blurRadius: 8),
                ],
              ),
            ),
          ),
          Positioned(
            top: 19,
            right: 20,
            child: Text('${current + 1}/${titles.length}'),
          ),
        ],
      ),
    );
  }
}

// SEARCH SCREEN

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = movies.where((movie) {
      return movie.title.toLowerCase().contains(query.toLowerCase()) ||
          movie.category.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(17),
        children: [
          const BrandHeader(),
          const SizedBox(height: 28),
          const Text(
            'Search World Snow',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 17),
          TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: 'Search movies, series...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: panel,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle(title: 'Search Results'),
          const SizedBox(height: 12),
          if (results.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Text('No movies found'),
              ),
            )
          else
            MovieList(items: results),
        ],
      ),
    );
  }
}

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const BrandHeader(),
          const SizedBox(height: 35),
          const CircleAvatar(
            radius: 48,
            backgroundColor: panel,
            child: Icon(Icons.person, size: 55, color: ice),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'Guest User',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              'Join World Snow today',
              style: TextStyle(color: Colors.white60),
            ),
          ),
          const SizedBox(height: 25),
          FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Login system coming soon')),
              );
            },
            child: const Text('Sign In / Create Account'),
          ),
          const SizedBox(height: 25),
          const ProfileOption(icon: Icons.workspace_premium, title: 'Premium Membership'),
          const ProfileOption(icon: Icons.video_library, title: 'My Uploads'),
          const ProfileOption(icon: Icons.favorite_border, title: 'My Favorites'),
          const ProfileOption(icon: Icons.account_balance_wallet, title: 'My Earnings'),
          const ProfileOption(icon: Icons.settings, title: 'Settings'),
          const ProfileOption(icon: Icons.help_outline, title: 'Help & Support'),
        ],
      ),
    );
  }
}

// REUSABLE COMPONENTS

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const CategoryChip({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 17, color: ice),
      label: Text(label),
      backgroundColor: panel,
      side: BorderSide.none,
    );
  }
}

class MovieList extends StatelessWidget {
  final List<Movie> items;
  const MovieList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 205,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 13),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 135,
            child: MovieCard(movie: items[index]),
          );
        },
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openMovie(context, movie),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: movie.colors,
                ),
              ),
              child: Icon(
                movie.icon,
                size: 55,
                color: ice.withOpacity(0.85),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            movie.category,
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;

  const ProfileOption({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 5),
      leading: Icon(icon, color: ice),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title coming soon')),
        );
      },
    );
  }
}

// MOVIE DETAILS

void openMovie(BuildContext context, Movie movie) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => MovieDetailScreen(movie: movie),
    ),
  );
}

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            backgroundColor: navy,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: movie.colors,
                  ),
                ),
                child: Icon(movie.icon, size: 130, color: ice),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${movie.category}  •  ${movie.duration}',
                    style: const TextStyle(color: ice),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'About this movie',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    movie.description,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Real video streaming will be connected in Phase 2'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Play Movie'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
