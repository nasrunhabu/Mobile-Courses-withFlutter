import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/models/places_models.dart';
import 'package:flutter_app/apps/pages/home_pages.dart';
import 'package:flutter_app/apps/pages/profile_page.dart';
import 'package:flutter_app/apps/pages/saved_pages.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int _selectedIndex = 0;
  final Set<int> _savedPlaceIds = {};

  void _updateSavedPlace(PlacesModels place, bool isSaved) {
    setState(() {
      if (isSaved) {
        _savedPlaceIds.add(place.id);
      } else {
        _savedPlaceIds.remove(place.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomePages(
            savedPlaceIds: _savedPlaceIds,
            onSavedChanged: _updateSavedPlace,
          ),
          SavedPages(
            savedPlaceIds: _savedPlaceIds,
            onSavedChanged: _updateSavedPlace,
          ),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_outlined),
            selectedIcon: Icon(Icons.favorite),
            label: 'Tersimpan',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle_outlined),
            selectedIcon: Icon(Icons.account_circle),
            label: 'Profil',
          ),
        ],
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
