import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/models/places_models.dart';
import 'package:flutter_app/apps/pages/detail_page.dart';
import 'package:flutter_app/apps/themes/colors.dart';

class SavedPages extends StatelessWidget {
  const SavedPages({
    super.key,
    required this.savedPlaceIds,
    required this.onSavedChanged,
  });

  final Set<int> savedPlaceIds;
  final void Function(PlacesModels place, bool isSaved) onSavedChanged;

  @override
  Widget build(BuildContext context) {
    final savedPlaces = places
        .where((place) => savedPlaceIds.contains(place.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Tersimpan'), centerTitle: true),
      body: savedPlaces.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border, size: 56, color: kGrey),
                    const SizedBox(height: 12),
                    const Text(
                      'Belum ada destinasi tersimpan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Simpan destinasi favoritmu untuk melihatnya di sini.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: kGrey),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: savedPlaces.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final place = savedPlaces[index];
                return Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.only(left: 12, right: 4),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        place.images,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 64,
                          height: 64,
                          color: kGrey.withValues(alpha: .2),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: kGrey,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      place.name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(place.location),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPages(
                            id: place.id,
                            name: place.name,
                            location: place.location,
                            rating: place.rating,
                            image: place.images,
                            description: place.description,
                            isSaved: true,
                            onSavedChanged: (isSaved) =>
                                onSavedChanged(place, isSaved),
                          ),
                        ),
                      );
                    },
                    trailing: IconButton(
                      tooltip: 'Hapus dari tersimpan',
                      onPressed: () => onSavedChanged(place, false),
                      icon: const Icon(Icons.favorite, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
