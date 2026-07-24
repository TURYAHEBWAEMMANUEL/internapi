// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';
import 'login_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  String _userName = "User";
  String _userEmail = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  // Load saved session details
  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('full_name') ?? "Foodie";
      _userEmail = prefs.getString('email') ?? "";
    });
  }

  // Logout Function
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clear all local session data

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    // List of screens corresponding to bottom nav tabs
    final List<Widget> pages = [
      _buildHomeTab(),
      _buildFoodsTab(),
      _buildProfileTab(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: primaryVibrant,
          unselectedItemColor: textMuted,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.restaurant_menu_outlined),
              activeIcon: Icon(Icons.restaurant_menu_rounded),
              label: "Foods",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person_rounded),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 1: HOME PAGE
  // ---------------------------------------------------------------------------
  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Good Day 👋", style: TextStyle(color: textMuted, fontSize: 14)),
                  Text(
                    _userName,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textDark),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 22,
                backgroundColor: circleBg,
                child: const Icon(Icons.notifications_none_rounded, color: primaryVibrant),
              )
            ],
          ),
          const SizedBox(height: 24),

          // Search Input
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: "Search dishes, restaurants...",
                hintStyle: TextStyle(color: textMuted, fontSize: 14),
                icon: Icon(Icons.search, color: primaryVibrant),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Promo Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: primaryVibrant,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "30% OFF",
                        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.extrabold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "On your first food order today!",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: primaryVibrant,
                          shape: const StadiumBorder(),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        ),
                        child: const Text("Order Now", style: TextStyle(fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                ),
                const Icon(Icons.fastfood_rounded, size: 70, color: Colors.white24),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Categories Title
          const Text(
            "Categories",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textDark),
          ),
          const SizedBox(height: 12),

          // Horizontal Category Chips
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _categoryChip("All", true),
                _categoryChip("Burgers", false),
                _categoryChip("Pizza", false),
                _categoryChip("Drinks", false),
                _categoryChip("Asian", false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? primaryVibrant : circleBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : textDark,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 2: FOODS MENU PAGE
  // ---------------------------------------------------------------------------
  Widget _buildFoodsTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Popular Dishes", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textDark)),
          const SizedBox(height: 6),
          const Text("Explore top-rated dishes near you", style: TextStyle(color: textMuted, fontSize: 14)),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final foods = [
                  {"name": "Cheeseburger Deluxe", "price": "\$8.99", "rating": "4.8"},
                  {"name": "Pepperoni Feast Pizza", "price": "\$14.50", "rating": "4.9"},
                  {"name": "Crispy Chicken Wings", "price": "\$10.20", "rating": "4.7"},
                  {"name": "Creamy Pasta Alfredo", "price": "\$12.00", "rating": "4.6"},
                ];
                final food = foods[index];

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: circleBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.lunch_dining_rounded, color: primaryVibrant, size: 36),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food["name"]!,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textDark),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                                Text(" ${food["rating"]}", style: const TextStyle(color: textMuted, fontSize: 13)),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              food["price"]!,
                              style: const TextStyle(color: primaryVibrant, fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.add_circle_rounded, color: primaryVibrant, size: 32),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TAB 3: PROFILE PAGE
  // ---------------------------------------------------------------------------
  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(color: circleBg, shape: BoxShape.circle),
            child: const Icon(Icons.person_rounded, size: 60, color: primaryVibrant),
          ),
          const SizedBox(height: 16),
          Text(_userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textDark)),
          const SizedBox(height: 4),
          Text(_userEmail, style: const TextStyle(color: textMuted, fontSize: 14)),
          const SizedBox(height: 32),

          // Option Items
          _profileOption(Icons.shopping_bag_outlined, "My Orders"),
          _profileOption(Icons.location_on_outlined, "Delivery Address"),
          _profileOption(Icons.payment_outlined, "Payment Methods"),
          _profileOption(Icons.settings_outlined, "Settings"),
          const Divider(height: 32),

          // Logout Button
          ListTile(
            onTap: _logout,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            ),
            title: const Text("Logout", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }

  Widget _profileOption(IconData icon, String title) {
    return ListTile(
      onTap: () {},
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: circleBg, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: primaryVibrant),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: textDark)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: textMuted),
    );
  }
}